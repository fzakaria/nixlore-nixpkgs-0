From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbox: 4.6.8 -> 4.7.1
Date: Sun, 27 Sep 2026 06:59:14 +0000
Message-ID: <563496.rc4114418517@nixpkgs.nixlore.dev>
In-Reply-To: <563496.rc4112874058@nixpkgs.nixlore.dev>
References: <563496@nixpkgs.nixlore.dev> <563496.rc4112874058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563496#discussion_r4114418517
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pgware/default.nix b/pkgs/development/python-modules/django-pgware/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  meta = {
> +    description = "Useful PostgreSQL-specific Django utiites";
> +    homepage = "https://github.com/Xof/django-pgware";
> +    changelog = "https://github.com/Xof/django-pgware/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = [
> +      lib.licenses.mit-modern
> +      lib.licenses.postgresql
> +    ];

Upstream seems to only list the postgresql license: https://github.com/Xof/django-pgware/tree/main?tab=License-1-ov-file
Only that listed on pypi aswell: https://pypi.org/project/django-pgware/
