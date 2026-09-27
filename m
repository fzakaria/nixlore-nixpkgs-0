From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlxbf-bootctl: various
Date: Sun, 27 Sep 2026 15:14:56 +0000
Message-ID: <567268.rc4115856505@nixpkgs.nixlore.dev>
In-Reply-To: <567268.patch.ffd546323a80@nixpkgs.nixlore.dev>
References: <567268@nixpkgs.nixlore.dev> <567268.patch.ffd546323a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567268#discussion_r4115856505
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlxbf-bootctl/package.nix b/pkgs/by-name/ml/mlxbf-bootctl/package.nix
> @@ -16,14 +19,16 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    meta = {
>      description = "Control BlueField boot partitions";
>      homepage = "https://github.com/Mellanox/mlxbf-bootctl";
>      license = lib.licenses.bsd2;
> -    changelog = "https://github.com/Mellanox/mlxbf-bootctl/releases/tag/${pname}-${version}";
> +    changelog = "https://github.com/Mellanox/mlxbf-bootctl/releases/tag/${finalAttrs.pname}-${finalAttrs.version}";

I suppose this changelog will be broken because of the nixpkgs' version scheme substitution?
