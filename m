From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dogpile-cache: update disabled tests for darwin
Date: Tue, 14 Jul 2026 09:49:26 +0000
Message-ID: <541520.rc3577857311@nixpkgs.nixlore.dev>
In-Reply-To: <541520.patch.955995bbdc09@nixpkgs.nixlore.dev>
References: <541520@nixpkgs.nixlore.dev> <541520.patch.955995bbdc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541520#discussion_r3577857311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogpile-cache/default.nix b/pkgs/development/python-modules/dogpile-cache/default.nix
> @@ -37,24 +34,11 @@ buildPythonPackage rec {
> [...]
> -    "test_get_value_plus_created_registry_unsafe_cache"
> -    "test_quick"
> -    "test_region_set_get_value"
> -    "test_region_set_multiple_values"
> -    "test_return_while_in_progress"
> -    "test_slow"
> +    # timing sensitive
> +    "tests/test_lock.py::ConcurrencyTest:"

```suggestion
    "tests/test_lock.py::ConcurrencyTest"
```
