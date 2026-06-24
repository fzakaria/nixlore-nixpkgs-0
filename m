From: "kenis0225" <kenis0225@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snipaste: 2.10.8 -> 2.11.3, add macOS support
Date: Wed, 24 Jun 2026 08:30:42 +0000
Message-ID: <533819.rc3465655369@nixpkgs.nixlore.dev>
In-Reply-To: <533819.rc3464729192@nixpkgs.nixlore.dev>
References: <533819@nixpkgs.nixlore.dev> <533819.rc3464729192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533819#discussion_r3465655369
X-GitHub-Login: kenis0225
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snipaste/package.nix b/pkgs/by-name/sn/snipaste/package.nix
> @@ -32,7 +29,58 @@ appimageTools.wrapType2 {
> [...]
> +      src
> +      passthru
> +      meta
> +      ;
> +
> +    extraInstallCommands = ''
> +      install -d $out/share/{applications,icons}
> +      cp ${contents}/usr/share/applications/*.desktop -t $out/share/applications/

Done! The version update and macOS support additions are now separated into two independent commits following the commit conventions. I will rebase the branch for all further adjustments to maintain a clean git tree.
