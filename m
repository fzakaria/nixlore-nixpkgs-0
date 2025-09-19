From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Fri, 19 Sep 2025 12:56:27 +0000
Message-ID: <439982.rc2362799925@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.da0a91673558@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.da0a91673558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2362799925
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wooting-udev-rules/package.nix b/pkgs/by-name/wo/wooting-udev-rules/package.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation {
>      homepage = "https://help.wooting.io/article/147-configuring-device-access-for-wootility-under-linux-udev-rules";
>      description = "udev rules that give NixOS permission to communicate with Wooting keyboards";
>      platforms = platforms.linux;
> -    license = "unknown";
> +    license = lib.licenses.publicDomain;

Ought to have a comment explaining the reasoning, and also the commit message is now wrong.
