From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sun, 26 Apr 2026 16:50:44 +0000
Message-ID: <480196.rc3143813836@nixpkgs.nixlore.dev>
In-Reply-To: <480196.rc3142572659@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.rc3142572659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3143813836
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1707,6 +1707,7 @@ mapAliases {
>    protonvpn-gui = warnAlias "'protonvpn-gui' has been renamed to/replaced by 'proton-vpn'" proton-vpn; # Added 2026-02-23
>    proxmark3-rrg = throw "'proxmark3-rrg' has been renamed to/replaced by 'proxmark3'"; # Converted to throw 2025-10-27
>    pscid = throw "'pscid' has been removed because it was unmaintained upstream"; # Added 2025-12-12
> +  psi = throw "'psi' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-15

Ah ig i pushed a little later than you commented and didn't see. Will review yours, i expect it to be basically the same.
