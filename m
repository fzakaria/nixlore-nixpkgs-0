From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.12.0 -> 0.14.0b2
Date: Tue, 28 Oct 2025 23:00:20 +0000
Message-ID: <454616.rc2471280982@nixpkgs.nixlore.dev>
In-Reply-To: <454616.rc2471224369@nixpkgs.nixlore.dev>
References: <454616@nixpkgs.nixlore.dev> <454616.rc2471224369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454616#discussion_r2471280982
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -81,6 +83,25 @@ buildPythonPackage rec {
> [...]
> +    # "tests/unittest/test_async.py"
> +    # "tests/unittest/test_async_session.py"
> +    # "tests/unittest/test_cookies.py"
> +    # "tests/unittest/test_curl.py"
> +    "tests/unittest/test_headers.py"
> +    "tests/unittest/test_impersonate.py"
> +    "tests/unittest/test_requests.py"
> +    "tests/unittest/test_upload.py"

OK, that was dumb of me. I forgot to save the change. Clearly it's time to step away from the computer.

Sorry for the brain fart. Change pushed and verified here.
