From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytikz-allefeld: unbreak with dontCheckPythonMetadata
Date: Sat, 31 Oct 2026 22:27:07 +0000
Message-ID: <581534.rc4433527356@nixpkgs.nixlore.dev>
In-Reply-To: <581534.patch.99a3a47bb165@nixpkgs.nixlore.dev>
References: <581534@nixpkgs.nixlore.dev> <581534.patch.99a3a47bb165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581534#discussion_r4433527356
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytikz-allefeld/default.nix b/pkgs/development/python-modules/pytikz-allefeld/default.nix
> @@ -31,6 +31,9 @@ buildPythonPackage {
>  
>    pythonImportsCheck = [ "tikz" ];
>  
> +  # https://pypi.org/project/pytikz/ is a different package

How about we link to https://github.com/allefeld/pytikz/issues/12?
