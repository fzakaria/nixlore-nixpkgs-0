From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Thu, 22 Jan 2026 17:52:04 +0000
Message-ID: <477789.rc2717985960@nixpkgs.nixlore.dev>
In-Reply-To: <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2717985960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -39,16 +41,16 @@
> [...]
> -  version = "2.0-unstable-2025-03-01";
> +  version = "26Q1";
>  
>    src = fetchFromGitHub {
>      owner = "The-OpenROAD-Project";
>      repo = "OpenROAD";
> -    rev = "e794373d44ac5421f0633d8dda7e5c59e8fe79bf";
> +    rev = finalAttrs.version;

```suggestion
    tagev = finalAttrs.version;
```
