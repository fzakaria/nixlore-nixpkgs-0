From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: 3.19.2-unstable-2025-10-12 -> 3.20.1
Date: Thu, 04 Dec 2025 10:22:43 +0000
Message-ID: <467108.rc2588427777@nixpkgs.nixlore.dev>
In-Reply-To: <467108.patch.3a99512bc122@nixpkgs.nixlore.dev>
References: <467108@nixpkgs.nixlore.dev> <467108.patch.3a99512bc122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467108#discussion_r2588427777
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vn/vnote/package.nix b/pkgs/by-name/vn/vnote/package.nix
> @@ -8,14 +8,14 @@
> [...]
> -  version = "3.19.2-unstable-2025-10-12";
> +  version = "3.20.1-unstable-2025-12-02";
>  
>    src = fetchFromGitHub {
>      owner = "vnotex";
>      repo = "vnote";
> -    rev = "1ebe3fd4ecef69c2bacb7f2ec915666f99195ce1";
> +    rev = "7c59d0d061d30f8f1f57eab855b73d3b1f452df1";

```suggestion
    tag = "v${finalAttrs.version}";
```
