From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Sun, 30 Aug 2026 08:00:00 +0000
Message-ID: <551916.rc3888820264@nixpkgs.nixlore.dev>
In-Reply-To: <551916.patch.ed8b6226df40@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev> <551916.patch.ed8b6226df40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#discussion_r3888820264
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -53,13 +56,34 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      we avoid nix-update-script and use our own update script instead.
>      See: <https://github.com/NixOS/nixpkgs/pull/294532#issuecomment-1987359650>
>    */

nit: this comment got detached from updateScript :O
