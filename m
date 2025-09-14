From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Sun, 14 Sep 2025 09:47:54 +0000
Message-ID: <439982.rc2347225766@nixpkgs.nixlore.dev>
In-Reply-To: <439982.rc2336942841@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.rc2336942841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2347225766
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
> +    license = lib.licenses.free;

The OpenSUSE spec file also says:

```
# based on https://github.com/KyleGospo/wooting-udev-rules
# plus the generic rule from
# https://help.wooting.io/article/147-configuring-device-access-for-wootility-under-linux-udev-rules
```

and that GitHub repo is GPL.

The rules are simple enough we could decide we think they're uncopyrightable, in which case probably the right thing would be licenses.publicDomain?
