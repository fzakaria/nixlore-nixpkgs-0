From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Wed, 04 Nov 2026 14:47:29 +0000
Message-ID: <545397.rc4469012148@nixpkgs.nixlore.dev>
In-Reply-To: <545397.patch.8bb2ced1413a@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev> <545397.patch.8bb2ced1413a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#discussion_r4469012148
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
> @@ -138,6 +155,9 @@ buildPythonPackage rec {
>      "test_test_socket_get_cert"
>      # Missing .wiremock/wiremock-standalone.jar
>      "test_wiremock"
> +    # `OperationalError: ... 'Mock' object is not iterable`. Upstream test/mock mismatch
> +    "test_request_throws_http_exception_for_non_retryable"
> +    "test_request_throws_http_exception_for_retryable"

These are also only relevant for aio FWICT.
