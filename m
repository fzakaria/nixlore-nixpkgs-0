From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srelay: 0.4.8 -> 0.4.9, add enovamaker as maintainer
Date: Mon, 19 Oct 2026 03:50:55 +0000
Message-ID: <575793.rc4310168383@nixpkgs.nixlore.dev>
In-Reply-To: <575793.patch.ea0aee4cb8cd@nixpkgs.nixlore.dev>
References: <575793@nixpkgs.nixlore.dev> <575793.patch.ea0aee4cb8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575793#discussion_r4310168383
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srelay/package.nix b/pkgs/by-name/sr/srelay/package.nix
> @@ -7,20 +7,18 @@
> [...]
>    pname = "srelay";
> -  version = "0.4.8";
> +  version = "0.4.9";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/project/socks-relay/socks-relay/srelay-${finalAttrs.version}/srelay-${finalAttrs.version}.tar.gz";
> -    sha256 = "1sn6005aqyfvrlkm5445cyyaj6h6wfyskfncfmds55x34hfyxpvl";
> +    hash = "sha256-nbxbLPpc1Mty2NaECEKZN8gAp809XaNeizFb9phNLtw=";

Also should be in a separate commit, since this is a clean up rather than part of the update.
