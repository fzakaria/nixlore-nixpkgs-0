From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: add repl dependency
Date: Tue, 26 May 2026 13:58:48 +0000
Message-ID: <524245.rc3304228147@nixpkgs.nixlore.dev>
In-Reply-To: <524245.patch.028ec74da0d9@nixpkgs.nixlore.dev>
References: <524245@nixpkgs.nixlore.dev> <524245.patch.028ec74da0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524245#discussion_r3304228147
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -123,6 +124,7 @@ buildPythonPackage (finalAttrs: {
>      pygobject3
>      pyxdg
>      xcffib
> +    prompt-toolkit

2 requests:

- Could you put it in an alphabetical order? Both here and in the arguments.
- Could you put a comment explaining this is meant for the shell? Since the build doesn't list it as a hard requirement, we'd like to avoid someone attempting in the future to remove it. A link to an upstream source code or something would be great.
