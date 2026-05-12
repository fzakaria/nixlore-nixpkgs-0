From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Tue, 12 May 2026 19:56:37 +0000
Message-ID: <513691.rc3229358158@nixpkgs.nixlore.dev>
In-Reply-To: <513691.rc3228817642@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.rc3228817642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3229358158
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
> @@ -3,6 +3,8 @@
>    fetchurl,
>    kio-extras,
>    cmake,
> +  pkg-config,
> +  extra-cmake-modules,

#519529
