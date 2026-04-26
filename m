From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghdl: 5.1.1 -> 6.0.0, fix gcc build, various fixes
Date: Sun, 26 Apr 2026 20:26:44 +0000
Message-ID: <509436.rc3144109931@nixpkgs.nixlore.dev>
In-Reply-To: <509436.patch.ee5f854be79a@nixpkgs.nixlore.dev>
References: <509436@nixpkgs.nixlore.dev> <509436.patch.ee5f854be79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509436#discussion_r3144109931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghdl/package.nix b/pkgs/by-name/gh/ghdl/package.nix
> @@ -21,47 +21,44 @@ assert backend == "mcode" || backend == "llvm" || backend == "gcc";
> [...]
>    pname = "ghdl-${backend}";
> -  version = "5.1.1";
> +  version = "6.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "ghdl";
>      repo = "ghdl";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
