From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-recurrence: init at 1.14
Date: Thu, 19 Mar 2026 14:30:30 +0000
Message-ID: <500987.rc2960472799@nixpkgs.nixlore.dev>
In-Reply-To: <500987.rc2954537262@nixpkgs.nixlore.dev>
References: <500987@nixpkgs.nixlore.dev> <500987.rc2954537262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500987#discussion_r2960472799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-recurrence/default.nix b/pkgs/development/python-modules/django-recurrence/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    python-dateutil
> +  ];
> +
> +  pythonImportsCheck = [ "recurrence" ];
> +
> +  nativeCheckInputs = [
> +    pytest-django
> +    pytest-cov

Use `pytest-cov-stub`
