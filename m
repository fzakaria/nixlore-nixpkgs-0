From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fix build, enable most tests
Date: Thu, 24 Jul 2025 02:18:10 +0000
Message-ID: <427800.rc2227164233@nixpkgs.nixlore.dev>
In-Reply-To: <427800.rc2226287422@nixpkgs.nixlore.dev>
References: <427800@nixpkgs.nixlore.dev> <427800.rc2226287422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427800#discussion_r2227164233
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/0001-tests-switch-to-a-local-git-repository-by-default.patch b/pkgs/development/python-modules/imageio/0001-tests-switch-to-a-local-git-repository-by-default.patch
> @@ -0,0 +1,23 @@
> [...]
> + 1 file changed, 1 insertion(+), 1 deletion(-)
> +
> +diff --git a/tests/conftest.py b/tests/conftest.py
> +index e7b79741070f25736e4cd0e02617f38457ecbdec..fe5308304aa100c5515fd28a82651c8efb1ff95f 100644
> +--- a/tests/conftest.py
> ++++ b/tests/conftest.py
> +@@ -26,7 +26,7 @@ def pytest_addoption(parser):
> +         "--test-images",

Thank you, I'll do exactly that.
