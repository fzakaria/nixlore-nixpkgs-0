From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Sun, 15 Nov 2026 14:12:38 +0000
Message-ID: <577286.rc4578745607@nixpkgs.nixlore.dev>
In-Reply-To: <577286.rc4528477989@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.rc4528477989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4578745607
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

Upstream relicensed the sounds to CC BY 4.0 (https://git.sable.moe/SableClient/sable-next/commit/848434aad06d3f9017547b924ade0b4c4796dc6d). It landed after the 2.3.9 tag, but the sound files in 2.3.9 are identical, so the license is now `AND [ agpl3Plus cc-by-40 ]` with a comment pointing to that commit, and the package stays free. Could you take another look?

Drafted with AI assistance (Claude Code), reviewed by me.
