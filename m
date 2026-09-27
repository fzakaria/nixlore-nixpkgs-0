From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Sun, 27 Sep 2026 17:56:44 +0000
Message-ID: <564353.rc4116355607@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.1f49b102cfc7@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.1f49b102cfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4116355607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mrsqm/default.nix b/pkgs/development/python-modules/mrsqm/default.nix
> @@ -10,28 +10,35 @@
> [...]
>  
> -  buildInputs = [ fftw ];
> +  nativeBuildInputs = [
> +    writableTmpDirAsHomeHook
> +  ];
>  
> -  nativeBuildInputs = [ cython ];
> +  # Include file only used at build time

```suggestion
```
