From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciijump: init at 1.0.2_beta-12
Date: Sat, 04 Oct 2025 10:33:11 +0000
Message-ID: <446693.rc2403899434@nixpkgs.nixlore.dev>
In-Reply-To: <446693.rc2403421631@nixpkgs.nixlore.dev>
References: <446693@nixpkgs.nixlore.dev> <446693.rc2403421631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446693#discussion_r2403899434
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciijump/package.nix b/pkgs/by-name/as/asciijump/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    description = "Small and funny ASCII-art game about ski jumping";
> +    homepage = "https://salsa.debian.org/games-team/asciijump";
> +    changelog = "https://salsa.debian.org/games-team/asciijump/-/blob/${finalAttrs.src.tag}/debian/changelog";
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "asciijump";
> +    platforms = lib.platforms.unix;

Fixed it with `NIX_CFLAGS_COMPILE = [ "-fsigned-char" ];`.

https://github.com/user-attachments/assets/79acbf14-9bdb-43c1-9f8a-c09eff4d7c7b
