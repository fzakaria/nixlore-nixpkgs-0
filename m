From: "Kyubai" <Kyubai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Wed, 18 Nov 2026 19:03:28 +0000
Message-ID: <456982.rc4619303242@nixpkgs.nixlore.dev>
In-Reply-To: <456982.rc4606301157@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.rc4606301157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4619303242
X-GitHub-Login: Kyubai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  buildPythonPackage,
> +  setuptools,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "dfir_ntfs";

I found the python package conventions, just wasn't aware of them so far.
I believe this should pass `pythonMetadataCheckPhase`.
