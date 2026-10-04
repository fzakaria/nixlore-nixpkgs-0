From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.tinygrad:_disable_broken_test?= =?utf-8?q?=5Ffloat=5Fto=5Ffp8e4m3=5Fextrem=E2=80=A6?=
Date: Sun, 04 Oct 2026 20:07:26 +0000
Message-ID: <570250.rc4179125311@nixpkgs.nixlore.dev>
In-Reply-To: <570250.patch.67010a00f30d@nixpkgs.nixlore.dev>
References: <570250@nixpkgs.nixlore.dev> <570250.patch.67010a00f30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570250#discussion_r4179125311
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -197,6 +197,8 @@ buildPythonPackage (finalAttrs: {
>      "test_recursive_pad"
>      # AssertionError: 23476983700 not greater than 60457564575 (performance test)
>      "test_flops"
> +    # Assertion error: Itemes are not equal (actual: 127, desired: 126)

```suggestion
    # Assertion error: Items are not equal (actual: 127, desired: 126)
```
?
