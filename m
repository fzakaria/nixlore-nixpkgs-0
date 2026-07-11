From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dbus-python: Re-enable tests
Date: Sat, 11 Jul 2026 03:35:54 +0000
Message-ID: <540549.rc3563055749@nixpkgs.nixlore.dev>
In-Reply-To: <540549.patch.0e7f37444a87@nixpkgs.nixlore.dev>
References: <540549@nixpkgs.nixlore.dev> <540549.patch.0e7f37444a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540549#discussion_r3563055749
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix

```suggestion
buildPythonPackage (finalAttrs: {
```
