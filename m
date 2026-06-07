From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 1.8.0 -> 1.14.0, fix, clean
Date: Sun, 07 Jun 2026 19:32:51 +0000
Message-ID: <526458.rc3369954779@nixpkgs.nixlore.dev>
In-Reply-To: <526458.rc3369853696@nixpkgs.nixlore.dev>
References: <526458@nixpkgs.nixlore.dev> <526458.rc3369853696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526458#discussion_r3369954779
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -93,6 +103,17 @@ buildPythonPackage rec {
>      "test_skip_maintenance"
>      "test_unpin"
>      "test_unpin_warning"
> +    "test_shared_libs_excludes_setuptools"
> +    # fixture 'mocker' not found

True, I did look for that by running a new nix-init, but it did not look at `dependency-group`: https://github.com/pypa/pipx/blob/main/pyproject.toml#L63

TIL
