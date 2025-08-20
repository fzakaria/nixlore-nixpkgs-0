From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mihomo-party: drop
Date: Wed, 20 Aug 2025 08:55:45 +0000
Message-ID: <435188.rc2287470539@nixpkgs.nixlore.dev>
In-Reply-To: <435188.patch.2b4121844195@nixpkgs.nixlore.dev>
References: <435188@nixpkgs.nixlore.dev> <435188.patch.2b4121844195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435188#discussion_r2287470539
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1316,6 +1316,7 @@ mapAliases {
>    midori = throw "'midori' original project has been abandonned upstream and the package was broken for a while in nixpkgs"; # Added 2025-05-19
>    midori-unwrapped = midori; # Added 2025-05-19
>    MIDIVisualizer = midivisualizer; # Added 2024-06-12
> +  mihomo-party = throw "'mihomo-party' has been removed since it is unmaintained"; # Added 2025-08-20

I don't think it is unmaintained, though? Perhaps license violation would be more appropriate here?
