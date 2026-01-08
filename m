From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alienwave: init at 0.4.0
Date: Thu, 08 Jan 2026 08:44:37 +0000
Message-ID: <477951.rc2671444429@nixpkgs.nixlore.dev>
In-Reply-To: <477951.patch.f08118036fec@nixpkgs.nixlore.dev>
References: <477951@nixpkgs.nixlore.dev> <477951.patch.f08118036fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477951#discussion_r2671444429
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alienwave/package.nix b/pkgs/by-name/al/alienwave/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = {
> +    description = "Simple ncurses shoot-'em-up game";
> +    homepage = "https://www.alessandropira.org/alienwave/aw.html";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ Zaczero ];
> +    mainProgram = "alienwave";
> +    platforms = lib.platforms.unix;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

```suggestion
```

This is by default
