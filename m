From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.runtype: init at 0.5.3
Date: Sat, 25 Apr 2026 16:54:55 +0000
Message-ID: <513379.rc3142272849@nixpkgs.nixlore.dev>
In-Reply-To: <513379.patch.f448d919d745@nixpkgs.nixlore.dev>
References: <513379@nixpkgs.nixlore.dev> <513379.patch.f448d919d745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513379#discussion_r3142272849
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runtype/default.nix b/pkgs/development/python-modules/runtype/default.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  poetry-core,
> +  ...

```suggestion
```
package recipes don't need ellipsis
