From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-monty: fix system libs
Date: Sun, 25 Oct 2026 16:53:02 +0000
Message-ID: <578843.rc4371591865@nixpkgs.nixlore.dev>
In-Reply-To: <578843.patch.25de9d7148af@nixpkgs.nixlore.dev>
References: <578843@nixpkgs.nixlore.dev> <578843.patch.25de9d7148af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578843#discussion_r4371591865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix
> @@ -33,10 +35,13 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [
> +    pkg-config
>      rustPlatform.cargoSetupHook
>      rustPlatform.maturinBuildHook
>    ];
>  
> +  buildInputs = [ pkgs.zstd ];

```suggestion
  buildInputs = [ zstd ];
```
