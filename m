From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at 0.0.328
Date: Sun, 28 Sep 2025 18:49:58 +0000
Message-ID: <446946.rc2386269640@nixpkgs.nixlore.dev>
In-Reply-To: <446946.patch.ec1d9408594e@nixpkgs.nixlore.dev>
References: <446946@nixpkgs.nixlore.dev> <446946.patch.ec1d9408594e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446946#discussion_r2386269640
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchzip,
> +  nix-update-script,
> +}:
> +
> +buildNpmPackage rec {

```suggestion
buildNpmPackage (finalAttrs: {
...
```
