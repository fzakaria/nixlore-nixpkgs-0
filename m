From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywidevine: init at 1.9.0
Date: Thu, 30 Jul 2026 14:57:12 +0000
Message-ID: <547411.rc3683766485@nixpkgs.nixlore.dev>
In-Reply-To: <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
References: <547411@nixpkgs.nixlore.dev> <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547411#discussion_r3683766485
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywidevine/default.nix b/pkgs/development/python-modules/pywidevine/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pyyaml,
> +  unidecode,
> +  click,
> +  pymp4,
> +  construct,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
