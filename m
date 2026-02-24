From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-discord: rewrite using yarn{Config,Build}Hooks
Date: Tue, 24 Feb 2026 23:45:28 +0000
Message-ID: <493048.rc2850084234@nixpkgs.nixlore.dev>
In-Reply-To: <493048.patch.939e1b8f6535@nixpkgs.nixlore.dev>
References: <493048@nixpkgs.nixlore.dev> <493048.patch.939e1b8f6535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493048#discussion_r2850084234
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-appservice-discord/package.nix b/pkgs/by-name/ma/matrix-appservice-discord/package.nix
> @@ -1,74 +1,97 @@
> [...]
> +
> +    runHook postInstall
>    '';
>  
> -  doCheck = true;
> +  # Tests don't fully succeed
> +  doCheck = false;
> +

Last I recall, tests were passing; what broke?
