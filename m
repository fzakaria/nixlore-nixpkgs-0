From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Mon, 29 Jun 2026 18:48:13 +0000
Message-ID: <536699.rc3493987019@nixpkgs.nixlore.dev>
In-Reply-To: <536699.patch.25f9933883dc@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev> <536699.patch.25f9933883dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#discussion_r3493987019
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -64,19 +76,13 @@ buildPythonPackage {
> [...]
>    ];
>  
> -  disabledTestPaths = [
> -    # TODO: remove disabledTestPaths once the test is fixed upstream.
> -    # https://github.com/pulumi/pulumi/pull/19080#discussion_r2309611222
> -    "lib/test/provider/experimental/test_property_value.py::test_nesting"
> -  ];
> -

Upstream PR got merged https://github.com/pulumi/pulumi/pull/19080#discussion_r2309611222

Tests still pass locally after removing this attribute.
