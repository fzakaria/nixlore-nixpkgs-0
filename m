From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonRelaxBuildSystemHook: init
Date: Sat, 21 Nov 2026 12:17:17 +0000
Message-ID: <590048.rc4652412783@nixpkgs.nixlore.dev>
In-Reply-To: <590048.patch.0f73c6fd99f4@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev> <590048.patch.0f73c6fd99f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048#discussion_r4652412783
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -651,6 +651,8 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
>  - `pytestCheckHook` to run tests with `pytest`. See [example usage](#using-pytestcheckhook).
>  - `pythonCatchConflictsHook` to fail if the package depends on two different versions of the same dependency.
>  - `pythonImportsCheckHook` to check whether importing the listed modules works.
> +- `pythonRelaxBuildSystemHook` will relax Python build dependencies restrictions for the package.

```suggestion
- `pythonRelaxBuildSystemHook` will relax Python build dependency restrictions for the package.
```
