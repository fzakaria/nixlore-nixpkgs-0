From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Move to by-name for easier maintenance
Date: Mon, 08 Dec 2025 09:13:31 +0000
Message-ID: <468897.rc2597728599@nixpkgs.nixlore.dev>
In-Reply-To: <468897.rc2597563518@nixpkgs.nixlore.dev>
References: <468897@nixpkgs.nixlore.dev> <468897.rc2597563518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468897#discussion_r2597728599
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
> @@ -0,0 +1 @@
> +{ python3 }: (python3.pkgs.callPackage ./default.nix { })

Fixed now by migrating default.nix
