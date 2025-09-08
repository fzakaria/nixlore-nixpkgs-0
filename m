From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.questionary: 2.1.0 -> 2.1.1
Date: Mon, 08 Sep 2025 19:32:53 +0000
Message-ID: <438375.rc2331181831@nixpkgs.nixlore.dev>
In-Reply-To: <438375.patch.1f270079cfcd@nixpkgs.nixlore.dev>
References: <438375@nixpkgs.nixlore.dev> <438375.patch.1f270079cfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438375#discussion_r2331181831
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -18,29 +18,31 @@ let
> [...]
>      owner = "codypiersall";
>      repo = "pynng";
>      rev = "2179328f8a858bbb3e177f66ac132bde4a5aa859";
> -    sha256 = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
> +    hash = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
>    };
>  
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.8.1";

The rest is okay, but I don't understand why is this version pinning necessary.
