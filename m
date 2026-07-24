From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt: remove gtk2 from qt.platformTheme
Date: Fri, 24 Jul 2026 21:03:34 +0000
Message-ID: <545071.rc3648137432@nixpkgs.nixlore.dev>
In-Reply-To: <545071.patch.c336ec894e6c@nixpkgs.nixlore.dev>
References: <545071@nixpkgs.nixlore.dev> <545071.patch.c336ec894e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545071#discussion_r3648137432
X-GitHub-Login: GrimmTheShrimp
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

should `qt6gtk2` also get a package drop then?
