From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Move to by-name for easier maintenance
Date: Mon, 08 Dec 2025 08:32:42 +0000
Message-ID: <468897.rc2597563518@nixpkgs.nixlore.dev>
In-Reply-To: <468897.patch.0636ac3d1a6e@nixpkgs.nixlore.dev>
References: <468897@nixpkgs.nixlore.dev> <468897.patch.0636ac3d1a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468897#discussion_r2597563518
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
> @@ -0,0 +1 @@
> +{ python3 }: (python3.pkgs.callPackage ./default.nix { })

Can't `override` inner package with this
