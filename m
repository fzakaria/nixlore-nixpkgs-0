From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: init at 0-unstable-2026-09-19
Date: Sun, 28 Sep 2025 00:41:13 +0000
Message-ID: <444436.rc2384406581@nixpkgs.nixlore.dev>
In-Reply-To: <444436.patch.c01ef4f2b9d7@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev> <444436.patch.c01ef4f2b9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436#discussion_r2384406581
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdvd/package.nix b/pkgs/by-name/cd/cdvd/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ncurses,
> +  tinyxxd,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cdvd";
> +  version = "0-unstable-2025-09-09";

Should be mirrored in commit message and pull request title
