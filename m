From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Fri, 08 May 2026 06:32:43 +0000
Message-ID: <513691.rc3206750748@nixpkgs.nixlore.dev>
In-Reply-To: <513691.rc3188925337@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.rc3188925337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3206750748
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1680,6 +1692,7 @@ mapAliases {
>    pocket-updater-utility = throw "'pocket-updater-utility' has been renamed to/replaced by 'pupdate'"; # Converted to throw 2025-10-27
>    podofo010 = throw "'podofo010' has been renamed to/replaced by 'podofo_0_10'"; # Converted to throw 2025-10-27
>    polipo = throw "'polipo' has been removed as it is unmaintained upstream"; # Added 2025-05-18
> +  polonium = throw "'polonium' has been removed, as Plasma 5 has reached end of life."; # Added 2026-05-01

Same as above.
