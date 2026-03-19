From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-dbbackup: init at 5.2.0
Date: Thu, 19 Mar 2026 14:03:27 +0000
Message-ID: <500634.rc2960289626@nixpkgs.nixlore.dev>
In-Reply-To: <500634.rc2953434649@nixpkgs.nixlore.dev>
References: <500634@nixpkgs.nixlore.dev> <500634.rc2953434649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500634#discussion_r2960289626
X-GitHub-Login: dotlambda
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

I'm talking about pep8
