From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vial: build from source
Date: Thu, 25 Sep 2025 11:30:15 +0000
Message-ID: <445989.rc2378778162@nixpkgs.nixlore.dev>
In-Reply-To: <445989.rc2378665697@nixpkgs.nixlore.dev>
References: <445989@nixpkgs.nixlore.dev> <445989.rc2378665697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445989#discussion_r2378778162
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vial/package.nix b/pkgs/by-name/vi/vial/package.nix
> @@ -1,28 +1,62 @@
> [...]
> -appimageTools.wrapType2 {
> +python3Packages.buildPythonPackage {
>    inherit pname version src;
>  
> -  extraInstallCommands = ''
> -    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> -    cp -r ${appimageContents}/usr/share/icons $out/share
> +  format = "other";

Done
