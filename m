From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] podofo{_1_0,}: remove wrong version from name
Date: Mon, 25 May 2026 13:42:43 +0000
Message-ID: <520658.rc3298473310@nixpkgs.nixlore.dev>
In-Reply-To: <520658.patch.95f9aff0d95a@nixpkgs.nixlore.dev>
References: <520658@nixpkgs.nixlore.dev> <520658.patch.95f9aff0d95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520658#discussion_r3298473310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1728,6 +1728,7 @@ mapAliases {
>    poac = throw "'poac' has been renamed to/replaced by 'cabinpkg'"; # Converted to throw 2025-10-27
>    pocket-updater-utility = throw "'pocket-updater-utility' has been renamed to/replaced by 'pupdate'"; # Converted to throw 2025-10-27
>    podofo010 = throw "'podofo010' has been renamed to/replaced by 'podofo_0_10'"; # Converted to throw 2025-10-27
> +  podofo_1_0 = throw "'podofo_1_0' has been deprecated in favour of 'podofo'"; # Added 2026-05-16

I think it is better to have this a throw instead of a warn to make sure people are aware that the explicit version they choose for the package changed.
