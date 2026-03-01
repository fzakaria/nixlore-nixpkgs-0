From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browser-sync: init at 3.0.3
Date: Sun, 01 Mar 2026 09:06:53 +0000
Message-ID: <487195.rc2868684188@nixpkgs.nixlore.dev>
In-Reply-To: <487195.patch.11ba0a3685bf@nixpkgs.nixlore.dev>
References: <487195@nixpkgs.nixlore.dev> <487195.patch.11ba0a3685bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487195#discussion_r2868684188
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browser-sync/package.nix b/pkgs/by-name/br/browser-sync/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  nodejs_22,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage rec {

Use finalAttrs.
