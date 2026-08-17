From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-modern-catppuccin-mocha-blue: init at 0-unstable-2026-08-10
Date: Mon, 17 Aug 2026 20:02:09 +0000
Message-ID: <551125.rc3798414150@nixpkgs.nixlore.dev>
In-Reply-To: <551125.patch.b64e30ee7487@nixpkgs.nixlore.dev>
References: <551125@nixpkgs.nixlore.dev> <551125.patch.b64e30ee7487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551125#discussion_r3798414150
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "bibata-modern-catppuccin-mocha-blue";
> +  version = "unstable-2026-08-10";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue/raw/refs/heads/main/pkgs/Bibata-Modern-Catppuccin-Mocha-Blue.tar.xz";

we do not fetch the source from `main` as it is bound to change.
