From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 03:12:47 +0000
Message-ID: <471715.rc2739662902@nixpkgs.nixlore.dev>
In-Reply-To: <471715.patch.265f33d85d36@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.patch.265f33d85d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2739662902
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
> @@ -33,27 +52,50 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = [ lib.maintainers.magnetophon ];
> +    maintainers = with lib.maintainers; [
> +      magnetophon
> +      mrtnvgr
> +    ];
>      license = lib.licenses.gpl3Plus;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = lib.platforms.linux;

Has this been tested in ARM?
