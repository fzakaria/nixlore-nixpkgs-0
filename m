From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fix build, enable most tests
Date: Wed, 23 Jul 2025 16:59:39 +0000
Message-ID: <427800.rc2226174275@nixpkgs.nixlore.dev>
In-Reply-To: <427800.rc2226164094@nixpkgs.nixlore.dev>
References: <427800@nixpkgs.nixlore.dev> <427800.rc2226164094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427800#discussion_r2226174275
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/0001-tests-switch-to-a-local-git-repository-by-default.patch b/pkgs/development/python-modules/imageio/0001-tests-switch-to-a-local-git-repository-by-default.patch
> @@ -0,0 +1,32 @@
> [...]
> +--- a/tests/conftest.py
> ++++ b/tests/conftest.py
> +@@ -16,7 +16,7 @@ IS_PYPY = "__pypy__" in sys.builtin_module_names
> + def pytest_configure(config):
> +     config.addinivalue_line(
> +         "markers",
> +-        "needs_internet: Marks a test that requires an active interent connection."
> ++        "needs_internet: Marks a test that requires an active internet connection."

No, we didn't need to fix this. Consider it a keyboard twitch; I'll remove.
