From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: fix meta.mainProgram
Date: Thu, 29 Jan 2026 14:29:17 +0000
Message-ID: <484235.rc2741942819@nixpkgs.nixlore.dev>
In-Reply-To: <484235.rc2733728450@nixpkgs.nixlore.dev>
References: <484235@nixpkgs.nixlore.dev> <484235.rc2733728450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484235#discussion_r2741942819
X-GitHub-Login: rszyma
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

done
