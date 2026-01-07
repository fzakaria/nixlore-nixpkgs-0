From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamlcore: init at 0.0.4
Date: Wed, 07 Jan 2026 01:47:37 +0000
Message-ID: <471711.rc2666803640@nixpkgs.nixlore.dev>
In-Reply-To: <471711.patch.7e5998202e2e@nixpkgs.nixlore.dev>
References: <471711@nixpkgs.nixlore.dev> <471711.patch.7e5998202e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471711#discussion_r2666803640
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlcore/default.nix b/pkgs/development/python-modules/yamlcore/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  pyyaml,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```

We can now use the finalAttrs pattern here.
There is ongoing proposal for the new documentation, so please take a look at that.
https://github.com/NixOS/nixpkgs/pull/477149
