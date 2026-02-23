From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pascube: 1.5.1 -> 1.7.0
Date: Mon, 23 Feb 2026 15:30:07 +0000
Message-ID: <481889.rc2841502561@nixpkgs.nixlore.dev>
In-Reply-To: <481889.patch.f0f242ec4e9f@nixpkgs.nixlore.dev>
References: <481889@nixpkgs.nixlore.dev> <481889.patch.f0f242ec4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481889#discussion_r2841502561
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pascube/package.nix b/pkgs/by-name/pa/pascube/package.nix
> @@ -52,45 +51,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    })
> -  ];
> -
> -  preFixup = ''
> -    qtWrapperArgs+=(
> -      --set QT_QPA_PLATFORM xcb
> -    )
> +  fixupPhase = ''

Can't we wrap it in the `installPhase`?
