From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmidump: init at 0-unstable-2026-03-13
Date: Fri, 25 Jul 2025 15:24:29 +0000
Message-ID: <427818.rc2231416367@nixpkgs.nixlore.dev>
In-Reply-To: <427818.rc2226457962@nixpkgs.nixlore.dev>
References: <427818@nixpkgs.nixlore.dev> <427818.rc2226457962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427818#discussion_r2231416367
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmidump/package.nix b/pkgs/by-name/wm/wmidump/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "wmidump";
> +  # Since the project does not specify a version,
> +  # so we'll use the commit number as one.
> +  version = "17";

Fixed.
