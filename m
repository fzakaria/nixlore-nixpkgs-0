From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] where-is-my-sddm-theme: fix Qt6 deps and Qt5 build error
Date: Thu, 16 Apr 2026 21:42:28 +0000
Message-ID: <510697.rc3096527513@nixpkgs.nixlore.dev>
In-Reply-To: <510697.rc3096386196@nixpkgs.nixlore.dev>
References: <510697@nixpkgs.nixlore.dev> <510697.rc3096386196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510697#discussion_r3096527513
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

Yeah very strange, it works for me too now
