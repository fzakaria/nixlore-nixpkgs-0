From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kanjize: init at 1.6.1
Date: Mon, 17 Aug 2026 10:42:43 +0000
Message-ID: <543902.rc3795668842@nixpkgs.nixlore.dev>
In-Reply-To: <543902.patch.4e08969fe536@nixpkgs.nixlore.dev>
References: <543902@nixpkgs.nixlore.dev> <543902.patch.4e08969fe536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543902#discussion_r3795668842
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kanjize/default.nix b/pkgs/development/python-modules/kanjize/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "kanjize";
> +  version = "1.6.1";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

This is [enabled by default for `buildPythonPackage`](https://github.com/NixOS/nixpkgs/blob/2e949b3170bdb9ebadfb16961f425c633c6c4d3c/pkgs/development/interpreters/python/mk-python-derivation.nix#L160).

```suggestion
```
