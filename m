From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardopc: fix version, homepage
Date: Wed, 29 Jul 2026 06:40:17 +0000
Message-ID: <546478.rc3671640612@nixpkgs.nixlore.dev>
In-Reply-To: <546478.patch.d7d1d9b784f4@nixpkgs.nixlore.dev>
References: <546478@nixpkgs.nixlore.dev> <546478.patch.d7d1d9b784f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546478#discussion_r3671640612
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ardopc/package.nix b/pkgs/by-name/ar/ardopc/package.nix
> @@ -11,12 +11,12 @@
> [...]
> -  version = "unstable-2021-08-28";
> +  version = "20210828";
>  
>    src = fetchFromGitHub {
>      owner = "hamarituc";
>      repo = "ardop";
> -    tag = "20210828";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
