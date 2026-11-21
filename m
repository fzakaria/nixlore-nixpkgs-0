From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lomiri,lomiri-qt6}.qqc2-suru-style: 0.20260619 -> 0.20261113
Date: Sat, 21 Nov 2026 19:20:04 +0000
Message-ID: <590853.rc4654553349@nixpkgs.nixlore.dev>
In-Reply-To: <590853.rc4646781785@nixpkgs.nixlore.dev>
References: <590853@nixpkgs.nixlore.dev> <590853.rc4646781785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590853#discussion_r4654553349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
> @@ -13,6 +13,7 @@
>    qtquickcontrols2 ? null,
>  
>    # Qt6-only
> +  morph-browser ? null,
>    qt5compat ? null,

Ah, that is the one case where it is kinda hard to resolve. I think we can only resolve this by dropping qt5 eventually.
