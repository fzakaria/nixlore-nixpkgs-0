From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] electron_42: init at 42.1.0, electron_{39,40,41}: updates
Date: Wed, 06 May 2026 12:46:56 +0000
Message-ID: <517263.rc3195501593@nixpkgs.nixlore.dev>
In-Reply-To: <517263.patch.995888b9d645@nixpkgs.nixlore.dev>
References: <517263@nixpkgs.nixlore.dev> <517263.patch.995888b9d645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517263#discussion_r3195501593
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5274,17 +5274,17 @@ with pkgs;
>  
>    aws-adfs = with python3Packages; toPythonApplication aws-adfs;
>  
> -  electron-source = callPackage ../development/tools/electron { };

This does not work, you have to put this into the derivation, like with `__structuredAttrs`
