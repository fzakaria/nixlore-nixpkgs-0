From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vial: build from source
Date: Thu, 25 Sep 2025 10:55:07 +0000
Message-ID: <445989.rc2378664124@nixpkgs.nixlore.dev>
In-Reply-To: <445989.patch.68a3878b11bb@nixpkgs.nixlore.dev>
References: <445989@nixpkgs.nixlore.dev> <445989.patch.68a3878b11bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445989#discussion_r2378664124
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbs/default.nix b/pkgs/development/python-modules/fbs/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pythonImportsCheck = [ "fbs_runtime" ];
> +
> +  meta = {
> +    description = "Framework for creating cross-platform desktop applications with Python and Qt";
> +    homepage = "https://build-system.fman.io";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = python.meta.platforms;
> +    changelog = "https://github.com/mherrmann/fbs/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/mherrmann/fbs/releases/tag/${src.tag}";
```
