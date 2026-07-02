From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rojo: 7.6.1 -> 7.7.0
Date: Thu, 02 Jul 2026 06:15:54 +0000
Message-ID: <537674.rc3510867783@nixpkgs.nixlore.dev>
In-Reply-To: <537674.patch.0a0a3772ca5f@nixpkgs.nixlore.dev>
References: <537674@nixpkgs.nixlore.dev> <537674.patch.0a0a3772ca5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537674#discussion_r3510867783
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rojo/package.nix b/pkgs/by-name/ro/rojo/package.nix
> @@ -10,17 +10,17 @@
> [...]
> +  version = "7.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "rojo-rbx";
>      repo = "rojo";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-h8gd91Nc35jTQ4u9YyQGOB+rkgRAos8lsjX+bWzvpDs=";
> +    hash = "sha256-MPdftJX1WYG4n8bi0lwEymbEWl7XbvqI3ngs6i+fVAg=";

```
  error: hash mismatch in fixed-output derivation '/nix/store/5j1nkl5pg6i0n34j1240l584ggix64bw-source.drv':
           specified: sha256-MPdftJX1WYG4n8bi0lwEymbEWl7XbvqI3ngs6i+fVAg=
              got:    sha256-2atNAiv51MNpxXdwvKSvtO1CGvQUOdUUOZszjAm3zi8=
```
