From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-tokenizers: disable on Darwin due to broken sentencepiece
Date: Sun, 30 Nov 2025 12:47:34 +0000
Message-ID: <466398.rc2573635978@nixpkgs.nixlore.dev>
In-Reply-To: <466398.patch.210e2b9572b4@nixpkgs.nixlore.dev>
References: <466398@nixpkgs.nixlore.dev> <466398.patch.210e2b9572b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466398#discussion_r2573635978
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-tokenizers/default.nix b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
> @@ -90,5 +90,9 @@ buildPythonPackage rec {
>      homepage = "https://github.com/meta-pytorch/tokenizers";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ GaetanLepage ];
> +    badPlatforms = [
> +      # See https://github.com/NixOS/nixpkgs/issues/466092

```suggestion
      # TODO
      # See https://github.com/NixOS/nixpkgs/issues/466092
```
Please, add a comment explaining the reason of the build failure.
