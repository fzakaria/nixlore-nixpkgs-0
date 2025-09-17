From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Wed, 17 Sep 2025 19:13:41 +0000
Message-ID: <427615.rc2356512639@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2330182861@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2330182861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2356512639
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "0.54";
> +
> +  pname = "dict-gcide";
> +  name = pname;
> +  dbName = pname;
> +
> +  sourceRoot = "./${pname}";

My past self made the requested changes, and I'll be adjusting how I use the `--database` option in things that consume this package.

Please do let me know if there be anything else that may prevent this PR from being acceptable :-)
