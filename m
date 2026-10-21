From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell, noctalia-qs: remove
Date: Wed, 21 Oct 2026 18:19:39 +0000
Message-ID: <576915.rc4340376853@nixpkgs.nixlore.dev>
In-Reply-To: <576915.patch.dc63f78770de@nixpkgs.nixlore.dev>
References: <576915@nixpkgs.nixlore.dev> <576915.patch.dc63f78770de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576915#discussion_r4340376853
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1936,6 +1935,7 @@ mapAliases {
>    nixStable = throw "'nixStable' has been renamed to/replaced by 'nixVersions.stable'"; # Converted to throw 2025-10-27
>    nm-tray = throw "'nm-tray' has been removed, as it only works with Plasma 5"; # Added 2025-08-30
>    nmapsi4 = throw "'nmapsi4' has been removed as it depended on qt5 webengine, which is EOL"; # Added 2026-04-25
> +  noctalia-shell = throw "'noctalia-shell' has been removed because it is no longer maintained, consider using 'noctalia' (v5) instead"; # Added 2026-10-22

There should be an alias for `noctalia-qs` as well, since it has been removed. No release notes needed imo.
