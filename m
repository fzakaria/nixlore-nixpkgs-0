From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: 19439 -> 19481
Date: Thu, 05 Feb 2026 18:26:53 +0000
Message-ID: <486079.rc2770541778@nixpkgs.nixlore.dev>
In-Reply-To: <486079.patch.988002cd4160@nixpkgs.nixlore.dev>
References: <486079@nixpkgs.nixlore.dev> <486079.patch.988002cd4160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486079#discussion_r2770541778
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
> @@ -11,15 +11,19 @@
> [...]
>        url = "https://josm.openstreetmap.de/download/josm-snapshot-${version}.jar";
> -      hash = "sha256-EuboKKNpApYlh9b78oB5AbtOM38oMe3NEa4fovA78Uk=";
> +      hash = "sha256-Hl3ZJ4VWU7xthes4dxS1TFPMFWGQfC/kN7BGE10RuF4=";
>      };
> -    macosx = fetchurl {
> -      url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java21.zip";
> -      hash = "sha256-b38Xd0qx0ceNtJ5UIWDJkGOvaHSB/46onPbd6LJ6siY=";
> +    macosx_x86-64 = fetchurl {

Why not official download link https://josm.openstreetmap.de/download/macosx/josm-macos-19481-java24.zip?
