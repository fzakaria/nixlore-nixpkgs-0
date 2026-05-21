From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znake: init at 1.18
Date: Thu, 21 May 2026 08:45:57 +0000
Message-ID: <521856.rc3279830431@nixpkgs.nixlore.dev>
In-Reply-To: <521856.rc3276972911@nixpkgs.nixlore.dev>
References: <521856@nixpkgs.nixlore.dev> <521856.rc3276972911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521856#discussion_r3279830431
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsnake/package.nix b/pkgs/by-name/zs/zsnake/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Simple colorful clone of the famous game Snake";
> +    homepage = "https://sourceforge.net/projects/znake-ulven/";
> +    mainProgram = "znake";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ castorNova2 ];

Fixed it
