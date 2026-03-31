From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-qs: 0.0.10 -> 0.0.12
Date: Tue, 31 Mar 2026 09:24:47 +0000
Message-ID: <505125.c4161180039@nixpkgs.nixlore.dev>
In-Reply-To: <505125@nixpkgs.nixlore.dev>
References: <505125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505125#issuecomment-4161180039
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me. Could you also make the same change as [noctalia-dev/noctalia-qs@bc4e551](https://github.com/noctalia-dev/noctalia-qs/commit/bc4e551d1d0caee8c2a8dedcba67a28bbebca54f) to match the upstream flake?

I force pushed those changes.

I also removed `dontStrip = false;`, since that should be its default value.
