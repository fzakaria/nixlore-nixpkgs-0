From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-dbbackup: init at 5.2.0
Date: Tue, 17 Mar 2026 14:15:30 +0000
Message-ID: <500634.rc2947095968@nixpkgs.nixlore.dev>
In-Reply-To: <500634.patch.93f0956ac297@nixpkgs.nixlore.dev>
References: <500634@nixpkgs.nixlore.dev> <500634.patch.93f0956ac297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500634#discussion_r2947095968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    "dbbackup/tests/commands/test_dbrestore.py::DbrestoreCommandRestoreBackupTest::test_decrypt"
> +    "dbbackup/tests/test_connectors/test_base.py::BaseCommandDBConnectorTest::test_run_command_with_parent_env"
> +    "dbbackup/tests/test_utils.py::Encrypt_FileTest::test_func"
> +    "dbbackup/tests/test_utils.py::Compress_FileTest::test_func"
> +  ];
> +  nativeCheckInputs = [
> +    django-storages
> +    flake8

```suggestion
```
