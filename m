From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyiceberg: 0.11.1 -> 0.12.0
Date: Sat, 19 Sep 2026 13:07:57 +0000
Message-ID: <560480.rc4053271348@nixpkgs.nixlore.dev>
In-Reply-To: <560480.patch.77bdf08b37de@nixpkgs.nixlore.dev>
References: <560480@nixpkgs.nixlore.dev> <560480.patch.77bdf08b37de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560480#discussion_r4053271348
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
> @@ -293,13 +286,9 @@ buildPythonPackage (finalAttrs: {
>      # Hangs forever (from tests/io/test_pyarrow.py)
>      "test_getting_length_of_file_gcs"
>  
> -    # Timing sensitive
> -    # AssertionError: assert 8 == 5
> -    "test_hive_wait_for_lock"

is it safe to remove this? This is in essence a flaky tests
