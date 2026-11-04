From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-statemachine: 3.2.1 -> 3.2.2
Date: Wed, 04 Nov 2026 22:35:21 +0000
Message-ID: <583350.rc4474200383@nixpkgs.nixlore.dev>
In-Reply-To: <583350.patch.7ed8e9adb13d@nixpkgs.nixlore.dev>
References: <583350@nixpkgs.nixlore.dev> <583350.patch.7ed8e9adb13d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583350#discussion_r4474200383
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
> @@ -50,9 +56,6 @@ buildPythonPackage (finalAttrs: {
>      # quite slow
>      "tests/test_weighted_transitions.py"
>      "tests/scxml/"
> -
> -    # requires sphinx, which is not worth pulling in for this relatively low-signal test
> -    "statemachine/contrib/diagram/sphinx_ext.py"

they added a bunch of other tests that use sphinx, so this can now run as well
