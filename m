From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wiktextract: init at 1.99.7-unstable-2026-03-26
Date: Sat, 28 Mar 2026 00:18:09 +0000
Message-ID: <441239.rc3003764304@nixpkgs.nixlore.dev>
In-Reply-To: <441239.patch.f750dd7e14e9@nixpkgs.nixlore.dev>
References: <441239@nixpkgs.nixlore.dev> <441239.patch.f750dd7e14e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441239#discussion_r3003764304
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wikitextprocessor/default.nix b/pkgs/development/python-modules/wikitextprocessor/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    "test_process_dump" # It requires Internet
> +    "test_fetchlanguage"
> +    "test_language_parser_function"

Why were the other two disabled?
