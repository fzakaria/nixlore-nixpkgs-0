From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uu-grep: init at 0.2.0
Date: Sun, 25 Oct 2026 10:12:06 +0000
Message-ID: <578261.rc4370463125@nixpkgs.nixlore.dev>
In-Reply-To: <578261.rc4368307560@nixpkgs.nixlore.dev>
References: <578261@nixpkgs.nixlore.dev> <578261.rc4368307560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578261#discussion_r4370463125
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uu-grep/package.nix b/pkgs/by-name/uu/uu-grep/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "uu-grep";

A counterexample would be `uutils-tar`, which is named `tarapp` upstream. I get the feeling upstream is simply inconsistent in that regard.
