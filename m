From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: pin electron to 39; add prince213 as maintainer
Date: Sat, 18 Apr 2026 06:11:34 +0000
Message-ID: <510075.rc3104678224@nixpkgs.nixlore.dev>
In-Reply-To: <510075.patch.9153c15dafd8@nixpkgs.nixlore.dev>
References: <510075@nixpkgs.nixlore.dev> <510075.patch.9153c15dafd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510075#discussion_r3104678224
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -79,7 +80,7 @@ let
>      installPhase = ''
>        runHook preInstall
>        mkdir -p $out/bin
> -      makeWrapper ${electron}/bin/electron $out/bin/obsidian \
> +      makeWrapper ${electron_39}/bin/electron $out/bin/obsidian \

Then this can be reverted.
