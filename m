From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: omnissa-horizon-client
Date: Thu, 28 Aug 2025 21:19:06 +0000
Message-ID: <435078.c3234970569@nixpkgs.nixlore.dev>
In-Reply-To: <435078@nixpkgs.nixlore.dev>
References: <435078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435078#issuecomment-3234970569
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/434426, now it has reached nixos-unstable.

It switched to a patched libxml that has fixes for those CVEs you see in the build failure.
