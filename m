From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Sat, 13 Sep 2025 17:49:28 +0000
Message-ID: <439982.rc2346869007@nixpkgs.nixlore.dev>
In-Reply-To: <439982.rc2336942841@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.rc2336942841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2346869007
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wooting-udev-rules/package.nix b/pkgs/by-name/wo/wooting-udev-rules/package.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation {
>      homepage = "https://help.wooting.io/article/147-configuring-device-access-for-wootility-under-linux-udev-rules";
>      description = "udev rules that give NixOS permission to communicate with Wooting keyboards";
>      platforms = platforms.linux;
> -    license = "unknown";
> +    license = lib.licenses.free;

Not really sure about this one, opensuse marked it as MIT the help page where we supposedly got it from doesn't say anything about anything close to a license.
