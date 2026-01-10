From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] constrict: init at 25.12.1
Date: Sat, 10 Jan 2026 13:05:43 +0000
Message-ID: <478601.rc2678639904@nixpkgs.nixlore.dev>
In-Reply-To: <478601.rc2678619155@nixpkgs.nixlore.dev>
References: <478601@nixpkgs.nixlore.dev> <478601.rc2678619155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478601#discussion_r2678639904
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = {
> +    description = "Compresses your videos to your chosen file size";
> +    homepage = "https://github.com/Wartybix/Constrict";
> +    changelog = "https://github.com/Wartybix/Constrict/releases/tag/${finalAttrs.src.rev}";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "constrict";
> +    teams = [ lib.teams.gnome-circle ];

No, because I'm in the team
