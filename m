From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.unsloth: 2026.3.8 -> 2026.4.1
Date: Fri, 03 Apr 2026 13:58:52 +0000
Message-ID: <506250.rc3032978606@nixpkgs.nixlore.dev>
In-Reply-To: <506250.rc3032959075@nixpkgs.nixlore.dev>
References: <506250@nixpkgs.nixlore.dev> <506250.rc3032959075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506250#discussion_r3032978606
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
> @@ -5,35 +5,33 @@
> [...]
>    transformers,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "trl";
> -  version = "0.27.0";
> +  version = "0.24.0";

Yes, and I had an issue that required a patch on Python code :thinking:
