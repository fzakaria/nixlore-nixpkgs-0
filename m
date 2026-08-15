From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZoneMinder ZoneMinder - Remote Code Execution
Date: Sat, 15 Aug 2026 16:38:16 +0000
Message-ID: <552178.c5303196560@nixpkgs.nixlore.dev>
In-Reply-To: <552178@nixpkgs.nixlore.dev>
References: <552178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552178#issuecomment-5303196560
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, nixos-unstable is supposed to have 1.38.3 ([PR](https://github.com/NixOS/nixpkgs/pull/532456)), but seems like Hydra failure or something prevents it to go to nixos-unstable channel (nixos-unstable-small has it). The latest version for 1.38.x series is 1.38.4 ([PR](https://github.com/NixOS/nixpkgs/pull/553031)).

Now, odd-versioned series (1.39.x) is a development series (similar to GStreamer). I can't determine if this issue affects 1.38.x line or not. So I'm not sure what to do now...
