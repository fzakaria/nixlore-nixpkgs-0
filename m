From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to disable STEP compression.
Date: Tue, 11 Nov 2025 14:40:18 +0000
Message-ID: <460055.rc2514494106@nixpkgs.nixlore.dev>
In-Reply-To: <460055.rc2514433307@nixpkgs.nixlore.dev>
References: <460055@nixpkgs.nixlore.dev> <460055.rc2514433307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460055#discussion_r2514494106
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/libraries.nix b/pkgs/by-name/ki/kicad/libraries.nix
> @@ -27,9 +28,9 @@ let
>  
>        postInstall =
>          lib.optionalString (name == "packages3d") ''

Because we still want to run stepreduce even if `compressStep` is off.
