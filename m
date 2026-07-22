From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.runtype: init at 0.5.3
Date: Wed, 22 Jul 2026 09:55:12 +0000
Message-ID: <513379.rc3629262135@nixpkgs.nixlore.dev>
In-Reply-To: <513379.patch.f448d919d745@nixpkgs.nixlore.dev>
References: <513379@nixpkgs.nixlore.dev> <513379.patch.f448d919d745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513379#discussion_r3629262135
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runtype/default.nix b/pkgs/development/python-modules/runtype/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  poetry-core,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  name = "runtype";
> +  version = "0.5.3";

```suggestion
  version = "0.5.3";

  __structuredAttrs = true;
```
This is required for new packages
