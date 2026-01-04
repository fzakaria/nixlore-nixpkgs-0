From: "spjoes" <spjoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] We10XOS-cursors: init at 0-unstable-2026-01-02
Date: Sun, 04 Jan 2026 00:31:54 +0000
Message-ID: <476444.rc2659232408@nixpkgs.nixlore.dev>
In-Reply-To: <476444.rc2659195871@nixpkgs.nixlore.dev>
References: <476444@nixpkgs.nixlore.dev> <476444.rc2659195871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476444#discussion_r2659232408
X-GitHub-Login: spjoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/we10xos-cursors/package.nix b/pkgs/by-name/we/we10xos-cursors/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "we10xos-cursors";
> +  version = "0-unstable-2026-01-02";

Got it! Didn't know if it was the date of the last commit upstream  or the date it was added to nixpkgs. Fixed in commit https://github.com/NixOS/nixpkgs/pull/476444/commits/f4de0d94f59e6fc888e0661a584059d76bd961a5
