From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartz-wm: 1.3.1 -> 1.3.2; modernize
Date: Thu, 11 Sep 2025 14:56:26 +0000
Message-ID: <435463.rc2341287022@nixpkgs.nixlore.dev>
In-Reply-To: <435463.rc2335850466@nixpkgs.nixlore.dev>
References: <435463@nixpkgs.nixlore.dev> <435463.rc2335850466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435463#discussion_r2341287022
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/quartz-wm/default.nix b/pkgs/servers/x11/quartz-wm/default.nix
> @@ -1,39 +1,47 @@
> [...]
> -  src = fetchurl {
> -    url = "http://xquartz-dl.macosforge.org/src/quartz-wm-${version}.tar.xz";
> -    sha256 = "1j8zd3p7rhay1s3sxq6anw78k5s59mx44xpqla2ianl62346a5g9";
> +  version = "1.3.2";
> +
> +  src = fetchgit {
> +    url = "https://gitlab.freedesktop.org/xorg/app/quartz-wm.git";
> +    tag = "quartz-wm-${finalAttrs.version}";

@jopejoe1 thanks for clarification.

In my mind, `nixpkgs` the project has a major PR backlog problem, and, humbly, it would **help the project** if committers were more eager to merge PRs that don't make anything **worse** comparing to **status quo**, even if there are (always) some additional stylistic improvements that **could** be included.

This is not to say I don't appreciate these stylistic comments. I do, and I will **try** to consider them for **next** contributions. But this one will stay as-is.

(Technically, it's not hard for me to respin the PR. But I won't because I think the nitpicking practice should stop.)
