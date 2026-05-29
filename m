From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: refactor dependencies
Date: Fri, 29 May 2026 20:01:26 +0000
Message-ID: <522839.rc3326642478@nixpkgs.nixlore.dev>
In-Reply-To: <522839.rc3319774066@nixpkgs.nixlore.dev>
References: <522839@nixpkgs.nixlore.dev> <522839.rc3319774066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522839#discussion_r3326642478
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
> @@ -84,11 +84,16 @@ pythonPackages.buildPythonApplication rec {
>        matplotlib
>        openai
>        markitdown
> +      pandas

Ah yes, thanks for catching that! the previous dependencies brought it in transitively, but indeed it is not needed anymore. Thanks!
