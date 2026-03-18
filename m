From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mailbox: init at 4.10.1
Date: Wed, 18 Mar 2026 15:57:31 +0000
Message-ID: <501014.rc2954500861@nixpkgs.nixlore.dev>
In-Reply-To: <501014.patch.ea44abfe24c0@nixpkgs.nixlore.dev>
References: <501014@nixpkgs.nixlore.dev> <501014.patch.ea44abfe24c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501014#discussion_r2954500861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mailbox/default.nix b/pkgs/development/python-modules/django-mailbox/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    django
> +    six
> +  ];

```suggestion
```
Upstream's `setup.py` has no `install_requires`. Are these required to import the module?
