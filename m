From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: 5.1.0 -> 5.1.1
Date: Wed, 26 Aug 2026 18:15:18 +0000
Message-ID: <556039.rc3865522587@nixpkgs.nixlore.dev>
In-Reply-To: <556039.patch.39708d4ad54d@nixpkgs.nixlore.dev>
References: <556039@nixpkgs.nixlore.dev> <556039.patch.39708d4ad54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556039#discussion_r3865522587
X-GitHub-Login: pbsds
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

This patching is getting excessive, please document it. Also, is it possible to involve/send these upstream?
