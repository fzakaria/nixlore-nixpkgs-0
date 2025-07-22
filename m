From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: 35 -> 36
Date: Tue, 22 Jul 2025 14:31:58 +0000
Message-ID: <427432.rc2222748296@nixpkgs.nixlore.dev>
In-Reply-To: <427432.patch.9afa91a92dd7@nixpkgs.nixlore.dev>
References: <427432@nixpkgs.nixlore.dev> <427432.patch.9afa91a92dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427432#discussion_r2222748296
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lf/lf/package.nix b/pkgs/by-name/lf/lf/package.nix
> @@ -8,16 +8,16 @@
> [...]
>    pname = "lf";
> -  version = "35";
> +  version = "36";
>  
>    src = fetchFromGitHub {
>      owner = "gokcehan";
>      repo = "lf";
>      rev = "r${version}";

```suggestion
    tag = "r${finalAttrs.version}";
```
