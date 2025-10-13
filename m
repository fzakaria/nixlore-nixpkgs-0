From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-router: init at 1.0.59
Date: Mon, 13 Oct 2025 08:25:41 +0000
Message-ID: <450678.rc2425546509@nixpkgs.nixlore.dev>
In-Reply-To: <450678.patch.d4d2689fc055@nixpkgs.nixlore.dev>
References: <450678@nixpkgs.nixlore.dev> <450678.patch.d4d2689fc055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450678#discussion_r2425546509
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-router/package.nix b/pkgs/by-name/cl/claude-code-router/package.nix
> @@ -0,0 +1,115 @@
> +{
> +  buildNpmPackage,
> +  esbuild,
> +  fetchFromGitHub,
> +  lib,
> +  makeWrapper,

Can you use `makeBinaryWrapper` by default?

```suggestion
  makeBinaryWrapper,
```
