From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Thu, 27 Aug 2026 14:23:38 +0000
Message-ID: <501051.rc3872649470@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3872137079@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3872137079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3872649470
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-select2/default.nix b/pkgs/development/python-modules/django-select2/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  dependencies = [
> +    django
> +    django-appconf
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

Thanks, fixed it.
