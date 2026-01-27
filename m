From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: fix meta.mainProgram
Date: Tue, 27 Jan 2026 20:34:42 +0000
Message-ID: <484235.rc2733728450@nixpkgs.nixlore.dev>
In-Reply-To: <484235.patch.e831dc6fa632@nixpkgs.nixlore.dev>
References: <484235@nixpkgs.nixlore.dev> <484235.patch.e831dc6fa632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484235#discussion_r2733728450
X-GitHub-Login: Sigmanificient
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

```suggestion
    mainProgram = "bolt-launcher";
```
