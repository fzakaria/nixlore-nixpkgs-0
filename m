From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerca: 0-unstable-2025-05-21 -> 0.3.3
Date: Wed, 07 Jan 2026 06:47:25 +0000
Message-ID: <453387.rc2667265619@nixpkgs.nixlore.dev>
In-Reply-To: <453387.patch.3f1bdf0771e0@nixpkgs.nixlore.dev>
References: <453387@nixpkgs.nixlore.dev> <453387.patch.3f1bdf0771e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453387#discussion_r2667265619
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cerca/package.nix b/pkgs/by-name/ce/cerca/package.nix
> @@ -4,18 +4,19 @@
> [...]
> +  tag = "v${version}";
>  
>    src = fetchFromGitHub {
>      owner = "cblgh";
>      repo = "cerca";
> -    rev = "722c38d96160ccf69dd7a8122b62660102b64a59";
> -    hash = "sha256-M5INnik/TIzH0Afi8/6/PnhwsAhd+kFaDHejfsmuhn0=";
> +    rev = tag;

```suggestion
    tag = "v${version}";
```
