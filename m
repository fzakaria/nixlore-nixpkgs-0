From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild: remove
Date: Mon, 08 Dec 2025 11:57:14 +0000
Message-ID: <466809.rc2598344064@nixpkgs.nixlore.dev>
In-Reply-To: <466809.patch.3e892ed3675b@nixpkgs.nixlore.dev>
References: <466809@nixpkgs.nixlore.dev> <466809.patch.3e892ed3675b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466809#discussion_r2598344064
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
> @@ -315,7 +313,6 @@ rec {
>          ''
>          + lib.optionalString stdenv.hostPlatform.isLinux ''
>            nixos-generate-config fake args
> -          nixos-rebuild fake args

@abathur Can I get your review here for the `resholve` test changes?
