From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlparse: init at 0.4.8
Date: Thu, 16 Jul 2026 21:14:36 +0000
Message-ID: <525636.rc3598969236@nixpkgs.nixlore.dev>
In-Reply-To: <525636.patch.2132ac177de5@nixpkgs.nixlore.dev>
References: <525636@nixpkgs.nixlore.dev> <525636.patch.2132ac177de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525636#discussion_r3598969236
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlparse/default.nix b/pkgs/development/python-modules/tlparse/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pytestCheckHook,
> +  versionCheckHook,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
