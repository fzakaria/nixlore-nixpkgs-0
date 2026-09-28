From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlxbf-bootctl: various
Date: Mon, 28 Sep 2026 11:08:33 +0000
Message-ID: <567268.rc4121417549@nixpkgs.nixlore.dev>
In-Reply-To: <567268.rc4115856505@nixpkgs.nixlore.dev>
References: <567268@nixpkgs.nixlore.dev> <567268.rc4115856505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567268#discussion_r4121417549
X-GitHub-Login: coolcuber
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

Nice catch, thanks.
