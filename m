From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: fix meta.mainProgram
Date: Wed, 28 Jan 2026 21:12:45 +0000
Message-ID: <484235.rc2738631488@nixpkgs.nixlore.dev>
In-Reply-To: <484235.rc2733728450@nixpkgs.nixlore.dev>
References: <484235@nixpkgs.nixlore.dev> <484235.rc2733728450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484235#discussion_r2738631488
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -164,6 +164,6 @@ buildFHSEnv {
>        iedame
>      ];
>      platforms = lib.platforms.linux;
> -    mainProgram = "${bolt.name}";
> +    mainProgram = "${bolt.pname}";

Indeed, reusing `pname` is a bad idea.
