From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: fix themed cursors on Linux
Date: Sat, 14 Nov 2026 13:25:15 +0000
Message-ID: <587689.rc4573652891@nixpkgs.nixlore.dev>
In-Reply-To: <587689.rc4572933657@nixpkgs.nixlore.dev>
References: <587689@nixpkgs.nixlore.dev> <587689.rc4572933657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587689#discussion_r4573652891
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
> @@ -163,6 +164,15 @@ stdenv.mkDerivation {
>      cp -r ${desktopItem}/share/applications/ $out/share/
>    '';
>  
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

OK, I used your solution.
