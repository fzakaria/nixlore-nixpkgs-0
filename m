From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kora-icon-theme: migrate to by-name
Date: Mon, 28 Jul 2025 12:59:11 +0000
Message-ID: <428855.rc2236350159@nixpkgs.nixlore.dev>
In-Reply-To: <428855.patch.f882afff2c68@nixpkgs.nixlore.dev>
References: <428855@nixpkgs.nixlore.dev> <428855.patch.f882afff2c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428855#discussion_r2236350159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kora-icon-theme/package.nix b/pkgs/by-name/ko/kora-icon-theme/package.nix
> @@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation rec {
>  
>    propagatedBuildInputs = [
>      adwaita-icon-theme
> -    breeze-icons
> +    libsForQt5.breeze-icons

`kdePackages.breeze-icons` might be a better choice, since it's the one that will keep getting updates.
