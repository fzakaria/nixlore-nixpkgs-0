From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popa3d: add license
Date: Fri, 11 Sep 2026 01:50:22 +0000
Message-ID: <562043.rc3985227468@nixpkgs.nixlore.dev>
In-Reply-To: <562043.rc3985215313@nixpkgs.nixlore.dev>
References: <562043@nixpkgs.nixlore.dev> <562043.rc3985215313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562043#discussion_r3985227468
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popa3d/package.nix b/pkgs/by-name/po/popa3d/package.nix
> @@ -47,5 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Tiny POP3 daemon with security as the primary goal";
>      mainProgram = "popa3d";
>      platforms = lib.platforms.linux;
> +    license = lib.licenses.bsd0;

Fair enough, somewhat forgot that was an option.
