From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gepa: init at 0.1.3
Date: Sun, 19 Jul 2026 22:54:51 +0000
Message-ID: <542175.rc3611508280@nixpkgs.nixlore.dev>
In-Reply-To: <542175.patch.151e1e250b15@nixpkgs.nixlore.dev>
References: <542175@nixpkgs.nixlore.dev> <542175.patch.151e1e250b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542175#discussion_r3611508280
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gepa/default.nix b/pkgs/development/python-modules/gepa/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  fetchFromGitHub,
> +  setuptools,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "gepa";
> +  version = "0.1.3";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
