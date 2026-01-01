From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throne: 1.0.8-unstable-2025-10-29 -> 1.0.13
Date: Thu, 01 Jan 2026 14:39:44 +0000
Message-ID: <475843.rc2656400943@nixpkgs.nixlore.dev>
In-Reply-To: <475843.patch.d380eba631b1@nixpkgs.nixlore.dev>
References: <475843@nixpkgs.nixlore.dev> <475843.patch.d380eba631b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475843#discussion_r2656400943
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
> @@ -19,20 +19,20 @@
> [...]
> +  version = "1.0.13";
>  
>    src = fetchFromGitHub {
>      owner = "throneproj";
>      repo = "Throne";
> -    rev = "54af50fc414ffaf98b3ff88e3dd8aa041c65e041";
> -    hash = "sha256-kfvsGw0RUYHkOUSeSA4egLl+gQqN4KkZKXX3CQQzYks=";
> +    rev = version;

```suggestion
    tag = finalAttrs.version;
```
