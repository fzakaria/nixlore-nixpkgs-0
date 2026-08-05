From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptvnator: init at 0.22.0
Date: Wed, 05 Aug 2026 07:10:22 +0000
Message-ID: <540929.rc3718651026@nixpkgs.nixlore.dev>
In-Reply-To: <540929.rc3716458831@nixpkgs.nixlore.dev>
References: <540929@nixpkgs.nixlore.dev> <540929.rc3716458831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540929#discussion_r3718651026
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +    description = "Cross-platform IPTV player application with support for m3u/m3u8 playlists, favorites, TV guide, and TV archive/catchup";
> +    homepage = "https://github.com/4gray/iptvnator";
> +    maintainers = with lib.maintainers; [ subham-roy ];
> +    changelog = "https://github.com/4gray/iptvnator/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "iptvnator";
> +    platforms = lib.platforms.linux;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

Removed it — it was added by AI by mistake.
