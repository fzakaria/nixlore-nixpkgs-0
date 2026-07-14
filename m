From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3packages/django-rest-knox: init at 5.1.0
Date: Tue, 14 Jul 2026 10:19:50 +0000
Message-ID: <541733.rc3578110455@nixpkgs.nixlore.dev>
In-Reply-To: <541733.patch.9b9c984417a6@nixpkgs.nixlore.dev>
References: <541733@nixpkgs.nixlore.dev> <541733.patch.9b9c984417a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541733#discussion_r3578110455
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rest-knox/default.nix b/pkgs/development/python-modules/django-rest-knox/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    freezegun
> +    pytest-django
> +    pytestCheckHook
> +  ];
> +
> +  env.DJANGO_SETTINGS_MODULE = "knox_project.settings";

set in preCheck instead.
