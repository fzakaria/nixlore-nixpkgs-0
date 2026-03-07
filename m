From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Sat, 07 Mar 2026 21:46:03 +0000
Message-ID: <486785.rc2900631667@nixpkgs.nixlore.dev>
In-Reply-To: <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev> <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#discussion_r2900631667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
> @@ -10,52 +10,52 @@
> [...]
>  
> -  nodejs = nodejs_20;
> -  yarn' = yarn.override { inherit nodejs; };
> -  defaultYarnOpts = [ ];
> +  nodejs = nodejs_22;
>  
> -  esbuild' = esbuild.override {
> +  esbuild_0272 = esbuild.override {

```suggestion
  esbuild' = esbuild.override {
```
We don't also want to update that line with every other update.
