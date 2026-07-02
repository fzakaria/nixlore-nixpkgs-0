From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-download: switch to pyproject
Date: Thu, 02 Jul 2026 08:10:38 +0000
Message-ID: <537710.rc3511459980@nixpkgs.nixlore.dev>
In-Reply-To: <537710.patch.c0ea83af87d9@nixpkgs.nixlore.dev>
References: <537710@nixpkgs.nixlore.dev> <537710.patch.c0ea83af87d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537710#discussion_r3511459980
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-download/default.nix b/pkgs/development/python-modules/requests-download/default.nix
> @@ -1,33 +1,29 @@
> [...]
>    requests,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "requests-download";
>    version = "0.1.2";
> +  pyproject = true;

add `__structuredAttrs = true;`
