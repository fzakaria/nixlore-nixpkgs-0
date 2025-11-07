From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ete: init at 0-unstable-2025-08-17
Date: Fri, 07 Nov 2025 18:23:20 +0000
Message-ID: <448949.rc2504908951@nixpkgs.nixlore.dev>
In-Reply-To: <448949.patch.d19f33e39448@nixpkgs.nixlore.dev>
References: <448949@nixpkgs.nixlore.dev> <448949.patch.d19f33e39448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448949#discussion_r2504908951
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ete/package.nix b/pkgs/by-name/et/ete/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  etlegacy-assets,
> +  ete-unwrapped,
> +  makeBinaryWrapper,
> +}:
> +
> +symlinkJoin {
> +  pname = "ete";
> +  version = ete-unwrapped.version;

```suggestion
  inherit (ete-unwrapped) version;
