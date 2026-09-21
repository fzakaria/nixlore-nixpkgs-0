From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fast-depends: init at 3.0.7
Date: Mon, 21 Sep 2026 20:30:41 +0000
Message-ID: <558048.rc4066161074@nixpkgs.nixlore.dev>
In-Reply-To: <558048.patch.91d0c3c67c12@nixpkgs.nixlore.dev>
References: <558048@nixpkgs.nixlore.dev> <558048.patch.91d0c3c67c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558048#discussion_r4066161074
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fast-depends/default.nix b/pkgs/development/python-modules/fast-depends/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "fast-depends";
> +  version = "3.0.7";
> +  pyproject = true;
> +  src = fetchFromGitHub {
> +    owner = "Lancetnik";
> +    repo = "FastDepends";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
