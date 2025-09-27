From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Sat, 27 Sep 2025 14:14:01 +0000
Message-ID: <446590.rc2384182951@nixpkgs.nixlore.dev>
In-Reply-To: <446590.rc2384165404@nixpkgs.nixlore.dev>
References: <446590@nixpkgs.nixlore.dev> <446590.rc2384165404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446590#discussion_r2384182951
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildInputs = [
> +    qt6.qtbase
> +    libusb1
> +    git
> +    udev
> +  ];
> +
> +  preConfigure = ''

Oh thanks, indeed with removing the explicit `buildPhase`, it doesn't keep falling back to C ANSI locale. Will remove this too.
