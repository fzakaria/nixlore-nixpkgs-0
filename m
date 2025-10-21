From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca: fix cross-compiled builds
Date: Tue, 21 Oct 2025 14:35:30 +0000
Message-ID: <453917.rc2448594417@nixpkgs.nixlore.dev>
In-Reply-To: <453917.patch.a16a4f1fe036@nixpkgs.nixlore.dev>
References: <453917@nixpkgs.nixlore.dev> <453917.patch.a16a4f1fe036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453917#discussion_r2448594417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
> @@ -47,6 +49,8 @@ python3.pkgs.buildPythonApplication rec {
>      })
>    ];
>  
> +  depsBuildBuild = [ pkg-config ];
> +
>    nativeBuildInputs = [
>      meson
>      ninja

Should we remove pkg-config from here?
