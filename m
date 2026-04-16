From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] where-is-my-sddm-theme: fix Qt6 deps and Qt5 build error
Date: Thu, 16 Apr 2026 21:29:29 +0000
Message-ID: <510697.rc3096474742@nixpkgs.nixlore.dev>
In-Reply-To: <510697.rc3096386196@nixpkgs.nixlore.dev>
References: <510697@nixpkgs.nixlore.dev> <510697.rc3096386196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510697#discussion_r3096474742
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix b/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix
> @@ -3,6 +3,7 @@
>    stdenvNoCC,
>    fetchFromGitHub,
>    nix-update-script,
> +  libsForQt5,

Its needed cause qt5compat.out do not have qtgraphicaleffects
