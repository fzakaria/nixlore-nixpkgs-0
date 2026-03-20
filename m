From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-recurrence: init at 1.14
Date: Fri, 20 Mar 2026 09:28:16 +0000
Message-ID: <500987.rc2964765811@nixpkgs.nixlore.dev>
In-Reply-To: <500987.rc2964060806@nixpkgs.nixlore.dev>
References: <500987@nixpkgs.nixlore.dev> <500987.rc2964060806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500987#discussion_r2964765811
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-recurrence/default.nix b/pkgs/development/python-modules/django-recurrence/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pytest-django,
> +  pytestCheckHook,
> +  pytest-cov-stub,
> +  setuptools-scm,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "django-recurrence";
> +  version = "1.11.1";

I also added the pdm-backend dependency that is necessary for 1.14
