From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nilearn: 0.13.1 -> 0.14.0, unbreak
Date: Sun, 16 Aug 2026 12:49:07 +0000
Message-ID: <552801.rc3791780923@nixpkgs.nixlore.dev>
In-Reply-To: <552801.rc3787729731@nixpkgs.nixlore.dev>
References: <552801@nixpkgs.nixlore.dev> <552801.rc3787729731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552801#discussion_r3791780923
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
> @@ -9,30 +9,32 @@
> [...]
> +  polars,
>  }:
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "nilearn";
> -  version = "0.13.1";
> +  version = "0.14.0";
>    pyproject = true;

I'll assume you meant __structuredAttrs :+1:
