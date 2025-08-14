From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-desktopeditors-unwrapped: init at 9.0.4
Date: Thu, 14 Aug 2025 08:19:29 +0000
Message-ID: <431070.rc2275849685@nixpkgs.nixlore.dev>
In-Reply-To: <431070.rc2275823786@nixpkgs.nixlore.dev>
References: <431070@nixpkgs.nixlore.dev> <431070.rc2275823786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431070#discussion_r2275849685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    glibc
> +    gcc-unwrapped.lib
> +    libudev0-shim
> +    pulseaudio
> +  ];
> +
> +in
> +stdenv.mkDerivation (self: {

> Can you find a quotation that says why `self` is a bad name for this?

No, it's not bad.  The most common pattern in Nixpkgs is `finalAttrs` so it's good to keep it that way, but it's all up to you.
