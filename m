From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-dbbackup: init at 5.2.0
Date: Wed, 18 Mar 2026 13:37:39 +0000
Message-ID: <500634.rc2953505646@nixpkgs.nixlore.dev>
In-Reply-To: <500634.rc2953434649@nixpkgs.nixlore.dev>
References: <500634@nixpkgs.nixlore.dev> <500634.rc2953434649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500634#discussion_r2953505646
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "dbbackup/tests/test_utils.py::Encrypt_FileTest::test_func"
> +    "dbbackup/tests/test_utils.py::Compress_FileTest::test_func"
> +  ];
> +
> +  nativeCheckInputs = [
> +    django-storages
> +    gnupg
> +    pep8

I think `gnupg` is needed because it will cause tests to fail after removing it.
