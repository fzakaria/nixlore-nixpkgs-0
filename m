From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jj-fzf: 0.33.0 -> 0.34.0, fix missing runtime dependencies
Date: Wed, 29 Oct 2025 09:08:39 +0000
Message-ID: <456681.rc2472224755@nixpkgs.nixlore.dev>
In-Reply-To: <456681.patch.32c13387eba4@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev> <456681.patch.32c13387eba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681#discussion_r2472224755
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -8,30 +8,95 @@
> [...]
> +  version = "0.34.0";
>  
>    src = fetchFromGitHub {
>      owner = "tim-janik";
>      repo = "jj-fzf";
> -    tag = "v${version}";
> -    hash = "sha256-iVgX2Lu06t1pCQl5ZGgl3+lTv4HAPKbD/83STDtYhdU=";
> +    rev = "v${version}";

`tag` attr was created exactly for tags
```suggestion
    tag = "v${version}";
```
