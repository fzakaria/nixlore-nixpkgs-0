From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt: remove gtk2 from qt.platformTheme
Date: Sat, 25 Jul 2026 00:35:09 +0000
Message-ID: <545071.rc3648910343@nixpkgs.nixlore.dev>
In-Reply-To: <545071.rc3648137432@nixpkgs.nixlore.dev>
References: <545071@nixpkgs.nixlore.dev> <545071.rc3648137432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545071#discussion_r3648910343
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
> @@ -12,10 +12,6 @@ let
>        qgnomeplatform
>        qgnomeplatform-qt6
>      ];
> -    gtk2 = [
> -      libsForQt5.qtstyleplugins
> -      qt6Packages.qt6gtk2

> should `qt6gtk2` also get a package drop then?

Yes. `qt6gtk2` really is used for GTK2 integration. If we drop GTK2 it would have nothing to integrate to Qt6.
