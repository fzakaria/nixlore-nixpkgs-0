From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix: update qt5 to qt6
Date: Mon, 08 Sep 2025 12:49:53 +0000
Message-ID: <438901.rc2330151013@nixpkgs.nixlore.dev>
In-Reply-To: <438901.rc2330077151@nixpkgs.nixlore.dev>
References: <438901@nixpkgs.nixlore.dev> <438901.rc2330077151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438901#discussion_r2330151013
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/default.nix b/pkgs/applications/misc/kiwix/default.nix
> @@ -35,6 +36,7 @@ mkDerivation rec {
>      qtwebengine
>      qtsvg
>      qtimageformats
> +    wrapQtAppsHook

Indeed. Fix up this and it looks like it'll be set to go.
