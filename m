From: "Likivik" <Likivik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: move to earthbuild 0.8.17
Date: Mon, 11 May 2026 23:51:42 +0000
Message-ID: <463269.rc3222838973@nixpkgs.nixlore.dev>
In-Reply-To: <463269.rc3222780451@nixpkgs.nixlore.dev>
References: <463269@nixpkgs.nixlore.dev> <463269.rc3222780451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463269#discussion_r3222838973
X-GitHub-Login: Likivik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -642,6 +642,7 @@ mapAliases {
>    e17gtk = throw "'e17gtk' has been removed because it was archived upstream."; # Added 2026-01-15
>    e-search = throw "'e-search' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
>    eagle = throw "'eagle' has been removed because official support ends 2026-06-07. It depended on qt5 webengine, which was removed for its numerous security issues. For more details, see the autodesk announcement at https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Autodesk-EAGLE-Announcement-Next-steps-and-FAQ.html"; # Added 2026-04-26
> +  earthly = throw "'earthly' has been discontinued. It is replaced by a community fork 'earthbuild'"; # Added 2025-11-19

official project does and lines 49,50 of the package.nix do symlink, so just needs a warnAlias instead of throw, yes;)
