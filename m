From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 07 Dec 2025 00:29:04 +0000
Message-ID: <466475.rc2595704615@nixpkgs.nixlore.dev>
In-Reply-To: <466475.patch.f68c665bfbad@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.patch.f68c665bfbad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2595704615
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babeldoc/package.nix b/pkgs/by-name/ba/babeldoc/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  pythonImportsCheck = [ "babeldoc" ];
> +
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +    python3Packages.pytestCheckHook
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
