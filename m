From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ekphos: init at 0.20.10
Date: Thu, 21 May 2026 05:44:15 +0000
Message-ID: <480670.rc3278903666@nixpkgs.nixlore.dev>
In-Reply-To: <480670.rc3278422339@nixpkgs.nixlore.dev>
References: <480670@nixpkgs.nixlore.dev> <480670.rc3278422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480670#discussion_r3278903666
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ek/ekphos/package.nix b/pkgs/by-name/ek/ekphos/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Lightweight, fast, terminal-based markdown research tool inspired by Obsidian";
> +    homepage = "https://www.ekphos.xyz/";
> +    downloadPage = "https://github.com/hanebox/ekphos";
> +    changelog = "https://github.com/hanebox/ekphos/releases/tag/v${finalAttrs.version}";

I think most derivations use the `finalAttrs.version` and not the `finalAttrs.src.tag` in case you override the `src` with something that is fetched with `fetchFromGitHub`
