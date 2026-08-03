From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:14:49 +0000
Message-ID: <546306.rc3707729521@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.f4e22d09baba@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.f4e22d09baba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707729521
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf-py/default.nix b/pkgs/development/python-modules/protobuf-py/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "protobuf-py";
> +  # connectrpc requires this exact version and e2b requires <0.2; bump all three
> +  # together.
> +  version = "0.1.1";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
