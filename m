From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Mon, 06 Oct 2025 07:18:31 +0000
Message-ID: <448901.rc2405153401@nixpkgs.nixlore.dev>
In-Reply-To: <448901.rc2405011153@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev> <448901.rc2405011153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#discussion_r2405153401
X-GitHub-Login: h7x4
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

`platforms` is usually meant to note which platforms the upstream software is supposed to support, and we use `broken` to signify what does not work in nixpkgs (also to make sure hydra does not try to build it). Nix does not have windows support as of now, but is often added to the `platforms` list as well.
