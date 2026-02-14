From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd componentization
Date: Sat, 14 Feb 2026 14:52:50 +0000
Message-ID: <490412.rc2807557705@nixpkgs.nixlore.dev>
In-Reply-To: <490412.patch.195e7867921f@nixpkgs.nixlore.dev>
References: <490412@nixpkgs.nixlore.dev> <490412.patch.195e7867921f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490412#discussion_r2807557705
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1824,6 +1793,7 @@ mapAliases {
>    syndicate_utils = throw "'syndicate_utils' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
>    synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
>    system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
> +  systemdLibs = systemd.lib; # Added 2026-MM-DD

Note to self: don't forget to fill in the MM-DD when this passes review.
