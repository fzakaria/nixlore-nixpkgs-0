From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lampghost: init at 0.3.1
Date: Sun, 21 Sep 2025 10:17:15 +0000
Message-ID: <439591.rc2366161724@nixpkgs.nixlore.dev>
In-Reply-To: <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev> <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591#discussion_r2366161724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lampghost/package.nix b/pkgs/by-name/la/lampghost/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    wails
> +    pkg-config
> +    copyDesktopItems
> +    glib-networking
> +    gsettings-desktop-schemas

This seems to be put in buildInputs
