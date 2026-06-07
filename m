From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 1.8.0 -> 1.14.0, fix, clean
Date: Sun, 07 Jun 2026 18:14:51 +0000
Message-ID: <526458.rc3369853696@nixpkgs.nixlore.dev>
In-Reply-To: <526458.patch.fe1a020dcce9@nixpkgs.nixlore.dev>
References: <526458@nixpkgs.nixlore.dev> <526458.patch.fe1a020dcce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526458#discussion_r3369853696
X-GitHub-Login: pbsds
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

is this perhaps due to a missing dependency?
