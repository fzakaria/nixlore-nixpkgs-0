From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: fix for Linux 6.19
Date: Sun, 22 Feb 2026 19:26:21 +0000
Message-ID: <490939.rc2838404942@nixpkgs.nixlore.dev>
In-Reply-To: <490939.rc2837109470@nixpkgs.nixlore.dev>
References: <490939@nixpkgs.nixlore.dev> <490939.rc2837109470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490939#discussion_r2838404942
X-GitHub-Login: yzhou216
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

@illdefined ping
