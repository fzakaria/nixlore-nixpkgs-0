From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] variety: 0.9.0-b1 -> 0.9.2
Date: Mon, 09 Nov 2026 18:17:49 +0000
Message-ID: <585616.rc4516298917@nixpkgs.nixlore.dev>
In-Reply-To: <585616.patch.4a89e6f51961@nixpkgs.nixlore.dev>
References: <585616@nixpkgs.nixlore.dev> <585616.patch.4a89e6f51961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585616#discussion_r4516298917
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
> @@ -91,7 +88,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    postInstall = ''
>      mkdir -p $out/share/applications
> -    intltool-merge --desktop-style po variety.desktop.in $out/share/applications/variety.desktop
> +    cp variety.desktop $out/share/applications/variety.desktop

Upstream renamed this file and untemplated it, now it is already translated and there is no need to run intltool

https://github.com/varietywalls/variety/commits/master/variety.desktop
