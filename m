From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.supertonic: init at 1.3.1
Date: Wed, 17 Jun 2026 20:04:02 +0000
Message-ID: <530862.rc3431105314@nixpkgs.nixlore.dev>
In-Reply-To: <530862.patch.4d1b7ff3e0e2@nixpkgs.nixlore.dev>
References: <530862@nixpkgs.nixlore.dev> <530862.patch.4d1b7ff3e0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530862#discussion_r3431105314
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supertonic/default.nix b/pkgs/development/python-modules/supertonic/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +let
> +  model = import ./model.nix { inherit fetchurl runCommand; };
> +in
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "supertonic";
> +  version = "1.3.1";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
