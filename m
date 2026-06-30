From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.deeptutor: init at 1.4.2
Date: Tue, 30 Jun 2026 07:58:08 +0000
Message-ID: <535249.rc3497086162@nixpkgs.nixlore.dev>
In-Reply-To: <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev> <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249#discussion_r3497086162
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeptutor/default.nix b/pkgs/development/python-modules/deeptutor/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +  qrcode,
> +  # Tests
> +  git,
> +  pytest-asyncio,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
