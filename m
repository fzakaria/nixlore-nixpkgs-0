From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_6_12: update 6.12.34 to 6.12.25 on nixos-24.11
Date: Thu, 24 Jul 2025 16:07:50 +0000
Message-ID: <428013.c3114043218@nixpkgs.nixlore.dev>
In-Reply-To: <428013@nixpkgs.nixlore.dev>
References: <428013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428013#issuecomment-3114043218
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 24.11 is https://github.com/NixOS/nixpkgs/pull/421486 and will not be receiving updates.

Indeed, my bad.

> Edit: kernel 6.12.35 has already been https://github.com/NixOS/nixpkgs/pull/420508 to release-24.11, which means you are not running the lastest revision on that channel.
> You can either update to it, go back to stable kernel 6.6... which is the default in that release, or upgrade to release-25.05

Yes, we are following nixos-24.11 in our flake.nix and this branch still has linux_6_12 version 6.12.34: https://github.com/NixOS/nixpkgs/blob/50ab793786d9de88ee30ec4e4c24fb4236fc2674/pkgs/os-specific/linux/kernel/kernels-org.json#L26-L29
but anyway, this release is EOL.
