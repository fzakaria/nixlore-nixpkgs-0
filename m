From: "ryanfanchiotti" <ryanfanchiotti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarpgen: init at 0-unstable-2025-08-12
Date: Fri, 29 May 2026 21:52:15 +0000
Message-ID: <524615.rc3327085744@nixpkgs.nixlore.dev>
In-Reply-To: <524615.rc3326758784@nixpkgs.nixlore.dev>
References: <524615@nixpkgs.nixlore.dev> <524615.rc3326758784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524615#discussion_r3327085744
X-GitHub-Login: ryanfanchiotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarpgen/package.nix b/pkgs/by-name/ya/yarpgen/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "yarpgen";
> +  version = "2.0";

fixed, thanks. note that the executable does print 2.0 when run with --version, would `2.0-unstable-2025-08-12` ever make sense here?
