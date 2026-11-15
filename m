From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbt-postgres: 1.9.0 -> 1.11.0
Date: Sun, 15 Nov 2026 07:42:21 +0000
Message-ID: <585143.rc4577525080@nixpkgs.nixlore.dev>
In-Reply-To: <585143.rc4570226674@nixpkgs.nixlore.dev>
References: <585143@nixpkgs.nixlore.dev> <585143.rc4570226674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585143#discussion_r4577525080
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
> @@ -34,14 +46,23 @@ buildPythonPackage rec {
> [...]
> +    pytestCheckHook
> +    pytest-dotenv
> +    pytest-mock
> +    pytest-xdist
> +  ];
> +
> +  enabledTestPaths = [
> +    "tests/unit" # other tests require running postgres

Thanks for the hint. I made it work with some additional configuration. The tests do take a few hours to run though..
