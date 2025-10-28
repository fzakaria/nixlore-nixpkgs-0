From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.12.0 -> 0.14.0b2
Date: Tue, 28 Oct 2025 22:37:56 +0000
Message-ID: <454616.rc2471245362@nixpkgs.nixlore.dev>
In-Reply-To: <454616.rc2471223960@nixpkgs.nixlore.dev>
References: <454616@nixpkgs.nixlore.dev> <454616.rc2471223960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454616#discussion_r2471245362
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -81,6 +83,25 @@ buildPythonPackage rec {
> [...]
> +
> +    # Hangs while testing
> +    "tests/unittest/test_websockets.py"
> +  ];
> +
> +  pytestFlags = [
> +    "-vv"
> +    "-x"

Oops, forgot to push the latest. Done.
