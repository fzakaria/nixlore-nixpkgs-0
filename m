From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Tue, 10 Nov 2026 17:52:15 +0000
Message-ID: <577286.rc4528477989@nixpkgs.nixlore.dev>
In-Reply-To: <577286.patch.c543a661a0cf@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.patch.c543a661a0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4528477989
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Rewrite of the Sable Matrix client in Rust and Svelte";
> +    homepage = "https://git.sable.moe/SableClient/sable-next";
> +    changelog = "https://git.sable.moe/SableClient/sable-next/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Plus;

The sounds are licensed under CC BY-NC 4.0, so this should probably be something like `license = with lib.licenses; AND [ agpl3plus cc-by-nc-40 ];`

see https://git.sable.moe/SableClient/sable-next/src/commit/d68fcea627fb26a7f134d3c8137a9bd633afc97c/LICENSE.sound
