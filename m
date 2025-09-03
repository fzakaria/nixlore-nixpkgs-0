From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verve: init at 0.3.2
Date: Wed, 03 Sep 2025 06:56:04 +0000
Message-ID: <439762.rc2317953744@nixpkgs.nixlore.dev>
In-Reply-To: <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
References: <439762@nixpkgs.nixlore.dev> <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439762#discussion_r2317953744
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verve/package.nix b/pkgs/by-name/ve/verve/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  fetchYarnDeps,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  cargo-tauri_1,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  nodejs,
> +  ...

```suggestion

```
ellipses don't belong in package recipes, callPackage can manage arbitrary args
