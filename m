From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.starfile: init at 0.5.13
Date: Sun, 19 Jul 2026 22:53:17 +0000
Message-ID: <543565.rc3611506180@nixpkgs.nixlore.dev>
In-Reply-To: <543565.patch.ab65a38c3d45@nixpkgs.nixlore.dev>
References: <543565@nixpkgs.nixlore.dev> <543565.patch.ab65a38c3d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543565#discussion_r3611506180
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starfile/default.nix b/pkgs/development/python-modules/starfile/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # tests
> +  typing-extensions,
> +  pytestCheckHook,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "starfile";
> +  version = "0.5.13";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
