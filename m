From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.covdefaults: init at 2.3.0
Date: Sun, 27 Sep 2026 15:24:03 +0000
Message-ID: <567494.rc4115893109@nixpkgs.nixlore.dev>
In-Reply-To: <567494.patch.ff11fa162838@nixpkgs.nixlore.dev>
References: <567494@nixpkgs.nixlore.dev> <567494.patch.ff11fa162838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567494#discussion_r4115893109
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/covdefaults/default.nix b/pkgs/development/python-modules/covdefaults/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  patches = [
> +    # Add support for coverage>=7.7.0. The patch is already in `main`
> +    # but not included in tag v2.3.0
> +    (fetchpatch2 {
> +      url = "https://github.com/asottile/covdefaults/commit/18fbb656ef7e90ccd2af5dbef6f100054d96c866.patch";
> +      hash = "sha256-slEheha677y28HBlXaPH5uyeD87BvudK1LPK4rOVGcw=";

This hash appears to be wrong, can you re-generate it?
