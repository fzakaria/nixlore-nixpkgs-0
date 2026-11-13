From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omacut: init at 0.8.4
Date: Fri, 13 Nov 2026 23:46:57 +0000
Message-ID: <587625.rc4569968342@nixpkgs.nixlore.dev>
In-Reply-To: <587625.rc4567711247@nixpkgs.nixlore.dev>
References: <587625@nixpkgs.nixlore.dev> <587625.rc4567711247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587625#discussion_r4569968342
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omacut/package.nix b/pkgs/by-name/om/omacut/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    owner = "omacom";
> +    repo = "omacut";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-g6xtaj6XSkP4B49H6McLQXV2pK9y0i2MwSF8R341mxw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    qt6.qmake

Ha, fair — `v0.4.0` actually did use `qmake` (`omacut.pro`), which I had grabbed from an older pin, and upstream switched to CMake since then. Updated to the current `0.8.3` release with `cmake` and `ctestCheckHook`.
