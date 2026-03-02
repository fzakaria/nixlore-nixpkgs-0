From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-bin: drop
Date: Mon, 02 Mar 2026 13:58:35 +0000
Message-ID: <495837.rc2872611765@nixpkgs.nixlore.dev>
In-Reply-To: <495837.patch.6ec1a9d74701@nixpkgs.nixlore.dev>
References: <495837@nixpkgs.nixlore.dev> <495837.patch.6ec1a9d74701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495837#discussion_r2872611765
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1758,6 +1758,7 @@ mapAliases {
>    shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
>    siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
>    sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
> +  signal-desktop-bin = signal-desktop; # Added 2026-03-02

This should not be silently changed, we need an error explaining why it was removed.
