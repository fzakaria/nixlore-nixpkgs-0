From: "cnf" <cnf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to disable STEP compression.
Date: Tue, 11 Nov 2025 14:23:40 +0000
Message-ID: <460055.rc2514433307@nixpkgs.nixlore.dev>
In-Reply-To: <460055.patch.5b6ebbcd364a@nixpkgs.nixlore.dev>
References: <460055@nixpkgs.nixlore.dev> <460055.patch.5b6ebbcd364a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460055#discussion_r2514433307
X-GitHub-Login: cnf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/libraries.nix b/pkgs/by-name/ki/kicad/libraries.nix
> @@ -27,9 +28,9 @@ let
>  
>        postInstall =
>          lib.optionalString (name == "packages3d") ''

why not use the same method here as for footprints?
