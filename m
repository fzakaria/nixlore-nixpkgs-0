From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-recurrence: init at 1.14
Date: Mon, 23 Mar 2026 05:19:28 +0000
Message-ID: <500987.rc2972924263@nixpkgs.nixlore.dev>
In-Reply-To: <500987.patch.1d357c8f3b33@nixpkgs.nixlore.dev>
References: <500987@nixpkgs.nixlore.dev> <500987.patch.1d357c8f3b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500987#discussion_r2972924263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-recurrence/default.nix b/pkgs/development/python-modules/django-recurrence/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "django-recurrence";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Hw9QebQuQfhooa6rhJ1+y7DTgPgaVF9kZzQ9H7NshmM=";
> +  };
> +
> +  build-system = [
> +    setuptools-scm
> +    pdm-backend

Why both?
