From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: 5.1.0 -> 5.1.1
Date: Thu, 27 Aug 2026 17:57:42 +0000
Message-ID: <556039.rc3874441308@nixpkgs.nixlore.dev>
In-Reply-To: <556039.rc3865522587@nixpkgs.nixlore.dev>
References: <556039@nixpkgs.nixlore.dev> <556039.rc3865522587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556039#discussion_r3874441308
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
> @@ -42,7 +42,9 @@ python3Packages.buildPythonApplication rec {
>      '';
>  
>    patches = [
> -    ./Port-to-paramiko-4.x.patch
> +    ./Port-to-paramiko-5.x.patch
> +    ./Fix-urllib-cafile.patch
> +    ./Fix-Python-SyntaxWarnings.patch

I have just updated the comments in package.nix to properly document what those patches are meant to do.

I have also gone ahead and emailed the developer directly (with the patches attached).
As soon as I get a response, I'll mention it here (and in the package comments, if pertinent).
