From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: init at 0-unstable-2026-09-19
Date: Sun, 28 Sep 2025 00:41:47 +0000
Message-ID: <444436.rc2384406755@nixpkgs.nixlore.dev>
In-Reply-To: <444436.patch.c01ef4f2b9d7@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev> <444436.patch.c01ef4f2b9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436#discussion_r2384406755
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdvd/package.nix b/pkgs/by-name/cd/cdvd/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      𝙰 𝚝𝚒𝚗𝚢 𝙲 / 𝚗𝚌𝚞𝚛𝚜𝚎𝚜 𝚎𝚢𝚎𝚌𝚊𝚗𝚍𝚢 for command line, 𝚍𝚛𝚊𝚠𝚜 𝚊 𝚋𝚘𝚞𝚗𝚌𝚒𝚗𝚐
> +      𝙳𝚟𝙳 𝚕𝚘𝚐𝚘 𝚠𝚒𝚝𝚑 𝚊 𝚏𝚎𝚠 𝚎𝚡𝚝𝚛𝚊 𝚏𝚎𝚊𝚝𝚞𝚛𝚎𝚜.
> +    '';
> +    homepage = "https://github.com/Szmelc-INC/cdvd";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    mainProgram = "cdvd";
> +    platforms = lib.platforms.all;

Does it work for MacOS too? If not, this should be changed to `lib.platforms.linux`.
