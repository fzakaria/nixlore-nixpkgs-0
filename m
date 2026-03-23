From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bork: fix build
Date: Mon, 23 Mar 2026 19:58:34 +0000
Message-ID: <502425.rc2977271198@nixpkgs.nixlore.dev>
In-Reply-To: <502425.rc2976973299@nixpkgs.nixlore.dev>
References: <502425@nixpkgs.nixlore.dev> <502425.rc2976973299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502425#discussion_r2977271198
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
> @@ -49,13 +54,19 @@ buildPythonPackage rec {
>      "bork.cli"
>    ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    writableTmpDirAsHomeHook

I'll wait for feedback before merging.
