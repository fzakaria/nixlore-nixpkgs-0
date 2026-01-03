From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] We10XOS-cursors: init at 0-unstable-2026-01-02
Date: Sat, 03 Jan 2026 22:52:40 +0000
Message-ID: <476444.rc2659195871@nixpkgs.nixlore.dev>
In-Reply-To: <476444.patch.10bb35752086@nixpkgs.nixlore.dev>
References: <476444@nixpkgs.nixlore.dev> <476444.patch.10bb35752086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476444#discussion_r2659195871
X-GitHub-Login: Sigmanificient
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

The version is the date of the last commit upstream, here `0-unstable-2020-11-03`
