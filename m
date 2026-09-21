From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ariadne-codegen: init at 0.19.0
Date: Mon, 21 Sep 2026 20:31:48 +0000
Message-ID: <558052.rc4066169249@nixpkgs.nixlore.dev>
In-Reply-To: <558052.patch.b28eb4363204@nixpkgs.nixlore.dev>
References: <558052@nixpkgs.nixlore.dev> <558052.patch.b28eb4363204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558052#discussion_r4066169249
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ariadne-codegen/default.nix b/pkgs/development/python-modules/ariadne-codegen/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "ariadne-codegen";
> +  version = "0.19.0";
> +  pyproject = true;
> +  src = fetchFromGitHub {
> +    owner = "mirumee";
> +    repo = "ariadne-codegen";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
