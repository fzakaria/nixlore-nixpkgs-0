From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fladder: init at 0.9.0
Date: Tue, 12 Aug 2025 01:30:08 +0000
Message-ID: <432313.rc2268362430@nixpkgs.nixlore.dev>
In-Reply-To: <432313.patch.842e2f772d70@nixpkgs.nixlore.dev>
References: <432313@nixpkgs.nixlore.dev> <432313.patch.842e2f772d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432313#discussion_r2268362430
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  buildInputs = [
> +    libdisplay-info
> +    mpv
> +    xorg.libXpresent
> +    xorg.libXScrnSaver

If you add `libXpresent` and `libXScrnSaver` to the import at the top, you don't have to add `xorg.` namespace.
