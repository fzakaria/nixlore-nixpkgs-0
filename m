From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-modern-catppuccin-mocha-blue: init at 0-unstable-2026-08-10
Date: Mon, 17 Aug 2026 20:01:14 +0000
Message-ID: <551125.rc3798408349@nixpkgs.nixlore.dev>
In-Reply-To: <551125.patch.b64e30ee7487@nixpkgs.nixlore.dev>
References: <551125@nixpkgs.nixlore.dev> <551125.patch.b64e30ee7487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551125#discussion_r3798408349
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Bibata Modern Catppuccin Mocha Blue cursor theme";
> +    homepage = "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ ];

new leaf pakcages must have a maintainer set, please check [Maintainers' README](https://github.com/NixOS/nixpkgs/blob/492f874466bf5a11603c78e2ec688de4959bb4ed/maintainers/README.md) to add your entry there.
