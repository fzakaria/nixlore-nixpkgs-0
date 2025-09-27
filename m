From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman4console: init at 1.3
Date: Sat, 27 Sep 2025 15:46:38 +0000
Message-ID: <446666.rc2384221437@nixpkgs.nixlore.dev>
In-Reply-To: <446666.rc2384214354@nixpkgs.nixlore.dev>
References: <446666@nixpkgs.nixlore.dev> <446666.rc2384214354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446666#discussion_r2384221437
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacman4console/package.nix b/pkgs/by-name/pa/pacman4console/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Console version of Pac-Man";
> +    homepage = "https://github.com/YoctoForBeaglebone/pacman4console";
> +    changelog = "https://github.com/YoctoForBeaglebone/pacman4console/blob/master/ChangeLog";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.unix;

I have noticed the notice, I'll review my submissions for missing mainProgram. Newbie mistake. :+1:
