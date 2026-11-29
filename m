From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.17.0 -> 1.18.0
Date: Sun, 29 Nov 2026 14:32:45 +0000
Message-ID: <593538.rc4731792330@nixpkgs.nixlore.dev>
In-Reply-To: <593538.patch.3a0d6b0759fe@nixpkgs.nixlore.dev>
References: <593538@nixpkgs.nixlore.dev> <593538.patch.3a0d6b0759fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593538#discussion_r4731792330
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librime/package.nix b/pkgs/by-name/li/librime/package.nix
> @@ -30,13 +30,14 @@ let
> [...]
> +  version = "1.18.0";
>  
>    src = fetchFromGitHub {
>      owner = "rime";
>      repo = "librime";
>      rev = finalAttrs.version;
> -    sha256 = "sha256-HhmLA5W4+8BVGTozKCWCNhrXOIlRlLN/FiOBHKvUGcM=";
> +    sha256 = "sha256-pMnGuDT6EHyipBZnFYk+FUnoDp7VbtWTholnRV1jnnA=";

```suggestion
    hash = "sha256-pMnGuDT6EHyipBZnFYk+FUnoDp7VbtWTholnRV1jnnA=";
```
