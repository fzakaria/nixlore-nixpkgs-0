From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Mon, 06 Oct 2025 06:17:20 +0000
Message-ID: <448901.rc2405023648@nixpkgs.nixlore.dev>
In-Reply-To: <448901.rc2405011153@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev> <448901.rc2405011153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#discussion_r2405023648
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      adda
> +      dzervas
> +      randoneering
> +    ];
> +    mainProgram = "atuin-desktop";
> +    platforms = lib.platforms.linux;

I did not want to mark Darwin as broken just yet (it should work), but maybe it is better to do it now before forgetting. Will do. Did you try running this derivation on Windows? I do not want to suggest we support that when no one is actually testing it.
