From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.2.1
Date: Sun, 19 Jul 2026 22:54:16 +0000
Message-ID: <542504.rc3611507428@nixpkgs.nixlore.dev>
In-Reply-To: <542504.patch.2feca1813955@nixpkgs.nixlore.dev>
References: <542504@nixpkgs.nixlore.dev> <542504.patch.2feca1813955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542504#discussion_r3611507428
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  typeguard,
> +  xxhash,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "dspy";
> +  version = "3.2.1";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
