From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napari: 0.6.4 -> 0.6.6
Date: Thu, 29 Jan 2026 23:49:14 +0000
Message-ID: <482475.rc2744000961@nixpkgs.nixlore.dev>
In-Reply-To: <482475.patch.476b8ef88937@nixpkgs.nixlore.dev>
References: <482475@nixpkgs.nixlore.dev> <482475.patch.476b8ef88937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482475#discussion_r2744000961
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
> @@ -104,6 +120,82 @@ mkDerivationWith buildPythonPackage rec {
> [...]
> +    rm src/napari/__init__.py
> +  '';
> +
> +  nativeCheckInputs = [
> +    hypothesis
> +    pretend
> +    pyautogui
> +    pytest-pretty

Can we just, drop it? Having pretty pytest summary is not useful for us, the same reason behind pytest-cov-stub.
