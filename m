From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Tue, 09 Sep 2025 08:41:26 +0000
Message-ID: <439528.rc2332540733@nixpkgs.nixlore.dev>
In-Reply-To: <439528.rc2330128348@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev> <439528.rc2330128348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#discussion_r2332540733
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/folium/default.nix b/pkgs/development/python-modules/folium/default.nix
> @@ -1,7 +1,8 @@
>  {
>    lib,
> -  branca,
>    buildPythonPackage,
> +  branca,
> +  chromedriver,

Well it *should* be used, but actually even with it, the tests doesn't pass.
