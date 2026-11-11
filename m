From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiddl: init at 3.4.4
Date: Wed, 11 Nov 2026 13:19:22 +0000
Message-ID: <564947.rc4538368781@nixpkgs.nixlore.dev>
In-Reply-To: <564947.patch.0b446d2549aa@nixpkgs.nixlore.dev>
References: <564947@nixpkgs.nixlore.dev> <564947.patch.0b446d2549aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564947#discussion_r4538368781
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "tiddl";
> +  version = "3.4.4";
> +  pyproject = true;
> +  __structuredAttrs = true;

```suggestion
```

This is now set by `buildPythonApplication`.
