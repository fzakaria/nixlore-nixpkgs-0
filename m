From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.py-evm: disabled from 3.14
Date: Sun, 01 Feb 2026 19:02:50 +0000
Message-ID: <485961.rc2751825075@nixpkgs.nixlore.dev>
In-Reply-To: <485961.rc2751822457@nixpkgs.nixlore.dev>
References: <485961@nixpkgs.nixlore.dev> <485961.rc2751822457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485961#discussion_r2751825075
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix
> @@ -76,5 +78,7 @@ buildPythonPackage rec {
>      homepage = "https://github.com/ethereum/py-evm";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ hellwolf ];
> +    # py-evm project has been archived by upstream; its support should be deprecated from "3.14".
> +    broken = pythonAtLeast "3.14";

I forgot to say, please move the comment as well.
