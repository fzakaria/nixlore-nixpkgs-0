From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 14 Jul 2026 16:52:08 +0000
Message-ID: <498040.rc3580991236@nixpkgs.nixlore.dev>
In-Reply-To: <498040.rc3549704517@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.rc3549704517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3580991236
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -367,19 +390,43 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
> +
> +    substituteInPlace tools/build_rust.py \
> +      --replace-fail 'features=["native-tls-vendored"],' ""
>    '';
> 
> +  pythonRelaxDeps = true;
> +
> +  pythonRemoveDeps = [

+1
