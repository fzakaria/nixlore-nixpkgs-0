From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: fix for Linux 6.19
Date: Sun, 22 Feb 2026 04:34:42 +0000
Message-ID: <490939.rc2837109470@nixpkgs.nixlore.dev>
In-Reply-To: <490939.patch.5e4242bed338@nixpkgs.nixlore.dev>
References: <490939@nixpkgs.nixlore.dev> <490939.patch.5e4242bed338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490939#discussion_r2837109470
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
> @@ -11,39 +10,33 @@ stdenv.mkDerivation {
> [...]
>    dontConfigure = true;
> -  dontBuild = true;
>    doInstallCheck = true;
>  
>    postPatch = ''
> -    # Use scripts/kernel-doc.py here, not scripts/kernel-doc because
> -    # patchShebangs skips symlinks
> -

Why are these lines removed?
