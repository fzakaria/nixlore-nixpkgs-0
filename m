From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-stdimage: init at 6.0.2
Date: Sat, 28 Mar 2026 14:51:59 +0000
Message-ID: <503978.rc3004914038@nixpkgs.nixlore.dev>
In-Reply-To: <503978.rc3001991728@nixpkgs.nixlore.dev>
References: <503978@nixpkgs.nixlore.dev> <503978.rc3001991728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503978#discussion_r3004914038
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-stdimage/default.nix b/pkgs/development/python-modules/django-stdimage/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    export DJANGO_SETTINGS_MODULE=tests.settings
> +  '';
> +
> +  disabledTestPaths = [
> +    # These tests failed on Django 5 or later

- https://github.com/inventree/InvenTree/issues/3210#issuecomment-3450656699
- https://github.com/codingjoe/django-stdimage/commit/0c5b5e58e966e125d5c35d8fb2199983a94cdc10
