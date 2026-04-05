From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hyperpyyaml: fix compatibility with ruamel-yaml 0.19
Date: Sun, 05 Apr 2026 23:06:44 +0000
Message-ID: <507090.rc3037471223@nixpkgs.nixlore.dev>
In-Reply-To: <507090@nixpkgs.nixlore.dev>
References: <507090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507090#discussion_r3037471223
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
> @@ -61,6 +61,7 @@ buildPythonPackage (finalAttrs: {
>    build-system = [ setuptools ];
>  
>    pythonRelaxDeps = [
> +    "huggingface-hub"

Should it help to merge https://github.com/NixOS/nixpkgs/pull/504839 first?
