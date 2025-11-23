From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivercarro: 0.6.0-unstable-2025-03-19 -> 0.6.0
Date: Sun, 23 Nov 2025 04:02:07 +0000
Message-ID: <448864.rc2553758914@nixpkgs.nixlore.dev>
In-Reply-To: <448864.patch.ffb900329872@nixpkgs.nixlore.dev>
References: <448864@nixpkgs.nixlore.dev> <448864.patch.ffb900329872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448864#discussion_r2553758914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rivercarro/package.nix b/pkgs/by-name/ri/rivercarro/package.nix
> @@ -8,22 +8,22 @@
> [...]
> +  version = "0.6.0";
>  
>    src = fetchFromSourcehut {
>      owner = "~novakane";
>      repo = "rivercarro";
> -    rev = "199800235645a1771e2551a64d5b4f5e2601888c";
> +    tag = "v${finalAttrs.version}";
>      fetchSubmodules = true;

```suggestion
```
We have no submodules here
