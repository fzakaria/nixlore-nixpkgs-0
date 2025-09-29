From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez: Use Nixpkgs deps, make more cross-compatible
Date: Mon, 29 Sep 2025 13:16:31 +0000
Message-ID: <444854.rc2387922603@nixpkgs.nixlore.dev>
In-Reply-To: <444854.patch.8529bb5b1601@nixpkgs.nixlore.dev>
References: <444854@nixpkgs.nixlore.dev> <444854.patch.8529bb5b1601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444854#discussion_r2387922603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zuo/package.nix b/pkgs/by-name/zu/zuo/package.nix
> @@ -2,27 +2,39 @@
> [...]
> +  version = "1.12";
>  
>    src = fetchFromGitHub {
>      owner = "racket";
>      repo = "zuo";
> -    rev = "v${version}";
> -    hash = "sha256-F7ba/4VVVhNDK/wqk+kgJKYxETS2pR9ZiDh0O0aOWn0=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
