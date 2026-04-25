From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 21:05:18 +0000
Message-ID: <480196.rc3142567663@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142567663
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -633,6 +633,13 @@ mapAliases {
> [...]
>    e17gtk = throw "'e17gtk' has been removed because it was archived upstream."; # Added 2026-01-15
> +  eagle = throw "
> +    'eagle' has been removed because official support ends 2026-06-07.
> +    It depended on qt5 webengine, which was removed for its numerous security issues.
> +
> +    For more details, see the autodesk announcement:
> +    https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Autodesk-EAGLE-Announcement-Next-steps-and-FAQ.html
> +  ";

The alias processing script, annoyingly, can’t handle multi‐line aliases like this. Could you rephrase this on one long line, and add a date?
