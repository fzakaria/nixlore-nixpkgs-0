From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-recurrence: init at 1.14
Date: Fri, 20 Mar 2026 13:59:07 +0000
Message-ID: <500987.rc2965933143@nixpkgs.nixlore.dev>
In-Reply-To: <500987.patch.1d357c8f3b33@nixpkgs.nixlore.dev>
References: <500987@nixpkgs.nixlore.dev> <500987.patch.1d357c8f3b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500987#discussion_r2965933143
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-recurrence/default.nix b/pkgs/development/python-modules/django-recurrence/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-Hw9QebQuQfhooa6rhJ1+y7DTgPgaVF9kZzQ9H7NshmM=";
> +  };
> +
> +  build-system = [ setuptools-scm ];
> +
> +  dependencies = [
> +    django
> +    pdm-backend

wrong place for this
