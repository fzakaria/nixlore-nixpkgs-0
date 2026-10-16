From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.25.1 -> 0.25.2
Date: Fri, 16 Oct 2026 03:48:55 +0000
Message-ID: <574614.rc4290735788@nixpkgs.nixlore.dev>
In-Reply-To: <574614.patch.9ce5995dd78a@nixpkgs.nixlore.dev>
References: <574614@nixpkgs.nixlore.dev> <574614.patch.9ce5995dd78a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574614#discussion_r4290735788
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -174,18 +174,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.asl20;
> -    platforms = lib.platforms.all;
> +    mainProgram = "qwen";
>      maintainers = with lib.maintainers; [
>        lonerOrz
>      ];
> +    platforms = lib.platforms.all;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

for platforms, this is the default and can be omitted.  For sourceProvenance, have you checked if the node_modules only contain source code?
