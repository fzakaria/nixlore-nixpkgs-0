From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-wt: init at 0.13.0
Date: Sun, 11 Jan 2026 22:49:58 +0000
Message-ID: <479107.rc2680448577@nixpkgs.nixlore.dev>
In-Reply-To: <479107.patch.2432dae38b0b@nixpkgs.nixlore.dev>
References: <479107@nixpkgs.nixlore.dev> <479107.patch.2432dae38b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479107#discussion_r2680448577
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-wt/package.nix b/pkgs/by-name/gi/git-wt/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +  git,
> +}:
> +
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
