From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Fri, 20 Feb 2026 00:12:43 +0000
Message-ID: <491595.rc2830753112@nixpkgs.nixlore.dev>
In-Reply-To: <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev> <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595#discussion_r2830753112
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weechat-matrix-rs/package.nix b/pkgs/by-name/we/weechat-matrix-rs/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  runCommand,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "weechat-matrix-rs";
> +  version = "0.1.0-unstable-2026-02-17";
> +
> +  src = fetchgit {

Please use [`fetchFromGitHub`](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub).
