From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.myenergi: init at 0.1.14
Date: Sat, 07 Mar 2026 18:03:23 +0000
Message-ID: <476576.rc2900159404@nixpkgs.nixlore.dev>
In-Reply-To: <476576.patch.e8957896b8ad@nixpkgs.nixlore.dev>
References: <476576@nixpkgs.nixlore.dev> <476576.patch.e8957896b8ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476576#discussion_r2900159404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myenergi/default.nix b/pkgs/development/python-modules/myenergi/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  setuptools,
> +  httpx,
> +  pycognito,
> +}:
> +buildPythonPackage rec {
> +  name = "myenergi";

```suggestion
  pname = "myenergi";
```
