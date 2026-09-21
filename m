From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asgi-correlation-id: init at 5.0.1
Date: Mon, 21 Sep 2026 20:29:42 +0000
Message-ID: <558043.rc4066153893@nixpkgs.nixlore.dev>
In-Reply-To: <558043.patch.e1497e7a3ada@nixpkgs.nixlore.dev>
References: <558043@nixpkgs.nixlore.dev> <558043.patch.e1497e7a3ada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558043#discussion_r4066153893
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asgi-correlation-id/default.nix b/pkgs/development/python-modules/asgi-correlation-id/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildPythonPackage,
> +  uv-build,
> +  starlette,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "asgi-correlation-id";
> +  version = "5.0.1";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
