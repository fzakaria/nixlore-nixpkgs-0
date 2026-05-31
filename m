From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Sun, 31 May 2026 07:52:17 +0000
Message-ID: <525227.rc3329887871@nixpkgs.nixlore.dev>
In-Reply-To: <525227.rc3319027722@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.rc3319027722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3329887871
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    description = "Puzzle platform game where you cooperate with your shadow to reach exit";
> +    homepage = "https://sourceforge.net/projects/meandmyshadow/";
> +    downloadPage = "https://github.com/acmepjz/meandmyshadow";
> +    mainProgram = "meandmyshadow";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ castorNova2 ];
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

done
