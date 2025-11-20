From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.insightface: fix crash when running importsCheckPhase in the sandbox
Date: Thu, 20 Nov 2025 00:08:29 +0000
Message-ID: <463309.rc2543927287@nixpkgs.nixlore.dev>
In-Reply-To: <463309.patch.5c40671a0451@nixpkgs.nixlore.dev>
References: <463309@nixpkgs.nixlore.dev> <463309.patch.5c40671a0451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463309#discussion_r2543927287
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
> @@ -30,13 +30,16 @@ buildPythonPackage rec {
>    version = "0.7.3";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";

Remove `pythonOlder` from inputs.
