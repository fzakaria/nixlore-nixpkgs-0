From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vertical-canvas: 1.4.10 -> 1.6.1
Date: Tue, 11 Nov 2025 10:31:26 +0000
Message-ID: <460606.rc2513688936@nixpkgs.nixlore.dev>
In-Reply-To: <460606.patch.5d4ed1bca4d2@nixpkgs.nixlore.dev>
References: <460606@nixpkgs.nixlore.dev> <460606.patch.5d4ed1bca4d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460606#discussion_r2513688936
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
> @@ -45,7 +45,10 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Plugin for OBS Studio to add vertical canvas";
>      homepage = "https://github.com/Aitum/obs-vertical-canvas";
> -    maintainers = with lib.maintainers; [ flexiondotorg ];
> +    maintainers = with lib.maintainers; [
> +      flexiondotorg
> +      jonhermansen

It's a good nixpkgs practice to add yourself as a maintainer in a second commit (and also reflect that in the PR title).
