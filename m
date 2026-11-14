From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Sat, 14 Nov 2026 18:32:33 +0000
Message-ID: <577286.rc4575110557@nixpkgs.nixlore.dev>
In-Reply-To: <577286.rc4528477989@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.rc4528477989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4575110557
X-GitHub-Login: j0lol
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

hi we are working on this ~sable team
