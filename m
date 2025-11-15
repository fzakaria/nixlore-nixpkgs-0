From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yutto: fix build by applying unreleased patch
Date: Sat, 15 Nov 2025 15:50:33 +0000
Message-ID: <461886.rc2529967740@nixpkgs.nixlore.dev>
In-Reply-To: <461886.patch.590a3a7640fa@nixpkgs.nixlore.dev>
References: <461886@nixpkgs.nixlore.dev> <461886.patch.590a3a7640fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461886#discussion_r2529967740
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
> @@ -21,6 +22,13 @@ python3Packages.buildPythonApplication rec {
>  
>    build-system = with python3Packages; [ uv-build ];
>  
> +  patches = [
> +    (pkgs.fetchpatch {

```suggestion
    (fetchpatch {
```
