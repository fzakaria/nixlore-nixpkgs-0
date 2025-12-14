From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-kra-ora-thumbnailer: init at 1.4
Date: Sun, 14 Dec 2025 02:50:07 +0000
Message-ID: <470562.rc2616668954@nixpkgs.nixlore.dev>
In-Reply-To: <470562.rc2616643985@nixpkgs.nixlore.dev>
References: <470562@nixpkgs.nixlore.dev> <470562.rc2616643985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470562#discussion_r2616668954
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-kra-ora-thumbnailer/package.nix b/pkgs/by-name/gn/gnome-kra-ora-thumbnailer/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "gnome-kra-ora-thumbnailer";
> +    tag = finalAttrs.version;
> +    hash = "sha256-zyEX8vOn8Gdt3B8sx3oXcRUpm2h2use4CUKsWqaqbaw=";
> +  };

I can change it if you like, this is just the order i was working on it in
