From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Sat, 14 Nov 2026 15:53:11 +0000
Message-ID: <577286.rc4574449339@nixpkgs.nixlore.dev>
In-Reply-To: <577286.rc4528477989@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.rc4528477989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4574449339
X-GitHub-Login: LashaKamadadze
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

I would rather this get fixed upstream and this package be truly free, so I've opened an issue there: https://git.sable.moe/SableClient/sable-next/issues/1885. I'll work on it and get back to this package.
