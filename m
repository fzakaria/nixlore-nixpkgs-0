From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-color-monitor: 0.9.3 -> 0.9.5
Date: Tue, 11 Nov 2025 10:30:51 +0000
Message-ID: <460615.rc2513687107@nixpkgs.nixlore.dev>
In-Reply-To: <460615.patch.5febdb24780f@nixpkgs.nixlore.dev>
References: <460615@nixpkgs.nixlore.dev> <460615.patch.5febdb24780f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460615#discussion_r2513687107
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
> @@ -38,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/norihiro/obs-color-monitor";
>      license = lib.licenses.gpl2Only;
>      platforms = lib.platforms.linux;
> -    maintainers = with lib.maintainers; [ hlad ];
> +    maintainers = with lib.maintainers; [
> +      hlad
> +      jonhermansen

It's a good nixpkgs practice to add yourself as a maintainer in a second commit (and also reflect that in the PR title).
