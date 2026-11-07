From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: 5.1.0 -> 5.1.1
Date: Sat, 07 Nov 2026 00:19:11 +0000
Message-ID: <556039.rc4499019237@nixpkgs.nixlore.dev>
In-Reply-To: <556039.rc3865522587@nixpkgs.nixlore.dev>
References: <556039@nixpkgs.nixlore.dev> <556039.rc3865522587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556039#discussion_r4499019237
X-GitHub-Login: OPNA2608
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

(FWIW, I had sent the software author a link to the initial paramiko patch for their information back on 03.07.2024)
