From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-stdimage: init at 6.0.2
Date: Tue, 31 Mar 2026 01:33:30 +0000
Message-ID: <503978.rc3012978992@nixpkgs.nixlore.dev>
In-Reply-To: <503978.rc3001991728@nixpkgs.nixlore.dev>
References: <503978@nixpkgs.nixlore.dev> <503978.rc3001991728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503978#discussion_r3012978992
X-GitHub-Login: kurogeek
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

Yes I will
