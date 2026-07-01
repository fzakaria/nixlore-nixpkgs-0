From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Wed, 01 Jul 2026 13:44:41 +0000
Message-ID: <479404.rc3506414575@nixpkgs.nixlore.dev>
In-Reply-To: <479404.patch.81e5327feea3@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.patch.81e5327feea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r3506414575
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miltertest/default.nix b/pkgs/development/python-modules/miltertest/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  hatchling,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "miltertest";
> +  version = "1.0.0";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
Same here.

LGTM otherwise
