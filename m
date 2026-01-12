From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdroidserver: 2.4.3 -> 2.4.3-unstable-2026-01-05
Date: Mon, 12 Jan 2026 15:45:42 +0000
Message-ID: <477514.rc2682844782@nixpkgs.nixlore.dev>
In-Reply-To: <477514.patch.d7dd6f410829@nixpkgs.nixlore.dev>
References: <477514@nixpkgs.nixlore.dev> <477514.patch.d7dd6f410829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477514#discussion_r2682844782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -60,48 +54,51 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +    "${lib.makeBinPath [
> +      apksigner
> +      gradlew-fdroid
> +    ]}"
>    ];
>  
> -  # no tests
> -  doCheck = false;

Do we now have tests?
