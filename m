From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: build and bundle lrclib-solver
Date: Mon, 18 May 2026 15:53:46 +0000
Message-ID: <521432.rc3260267172@nixpkgs.nixlore.dev>
In-Reply-To: <521432.patch.ce70ace726fe@nixpkgs.nixlore.dev>
References: <521432@nixpkgs.nixlore.dev> <521432.patch.ce70ace726fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521432#discussion_r3260267172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -45,19 +45,41 @@ let
> [...]
>    src = fetchFromGitHub {
>      owner = "Taiko2k";
>      repo = "Tauon";
>      tag = "v${version}";
>      hash = "sha256-Z/+8UCtwvY9000b1Y+HaTIehK8axzyR+eeeBPhllS4U=";
>    };
>  
> +  # Very simple bundled rust app.

```suggestion
```
