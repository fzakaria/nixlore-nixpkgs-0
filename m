From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unblob: 25.5.26 -> 26.3.30
Date: Fri, 27 Mar 2026 22:20:35 +0000
Message-ID: <504017.rc3003496977@nixpkgs.nixlore.dev>
In-Reply-To: <504017@nixpkgs.nixlore.dev>
References: <504017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504017#discussion_r3003496977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/turn-off-pytest-cov.patch b/pkgs/by-name/un/unblob/turn-off-pytest-cov.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 71d7d78e..9f165db6 100644
> +--- i/pyproject.toml
> ++++ w/pyproject.toml
> +@@ -171,7 +171,6 @@ parametrize-names-type = "csv"
> + "attr".msg = "Use `attrs` (with an 's') instead"
> + 
> + [tool.pytest.ini_options]
> +-addopts = "--cov --cov-fail-under=90"

Use `pytest-cov-stub` instead of the patch.
