From: "Mr-Banana-Egg" <Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Thu, 25 Jun 2026 11:05:52 +0000
Message-ID: <492094.rc3473884775@nixpkgs.nixlore.dev>
In-Reply-To: <492094.rc3468742169@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.rc3468742169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r3473884775
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pkg-config,
> +  fetchFromGitea,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "gtk-nocsd";
> +  version = "0-unstable-2026-02-22";
> +  src = fetchFromGitea {

Thank you, fixed and squashed.
