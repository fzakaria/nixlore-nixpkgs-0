From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Wed, 17 Sep 2025 13:08:47 +0000
Message-ID: <443046.rc2355471530@nixpkgs.nixlore.dev>
In-Reply-To: <443046.rc2348976677@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev> <443046.rc2348976677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#discussion_r2355471530
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -121,7 +121,7 @@ let
>      // {
>        meta = {
>          description = "NixOS system tarball for ${system} - ${stdenv.hostPlatform.linux-kernel.name}";
> -        maintainers = map (x: lib.maintainers.${x}) maintainers;

I would gladly accept and merge a PR that does this transformation.
