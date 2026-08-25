From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wawa: init at 0.1.0
Date: Tue, 25 Aug 2026 02:00:39 +0000
Message-ID: <543854.rc3848968330@nixpkgs.nixlore.dev>
In-Reply-To: <543854.patch.e60713f31642@nixpkgs.nixlore.dev>
References: <543854@nixpkgs.nixlore.dev> <543854.patch.e60713f31642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543854#discussion_r3848968330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wawa/package.nix b/pkgs/by-name/wa/wawa/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pkg-config,
> +  wayland-scanner,
> +  wayland,
> +  wayland-protocols,
> +}:
> +stdenv.mkDerivation {
> +  pname = "wawa";
> +  version = "0-unstable-2026-08-21";

There is a tag now, we should fetch that https://codeberg.org/sewn/wawa/src/tag/0.1.0
