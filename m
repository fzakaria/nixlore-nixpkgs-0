From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Fri, 19 Sep 2025 17:05:02 +0000
Message-ID: <444217.rc2363696167@nixpkgs.nixlore.dev>
In-Reply-To: <444217.rc2363354946@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.rc2363354946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2363696167
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Graphing calculator that can faithfully plot arbitrary mathematical relations";
> +    homepage = "https://github.com/unageek/graphest";
> +    downloadPage = "https://github.com/unageek/graphest/releases";
> +    changelog = "https://github.com/unageek/graphest/releases/tag/${finalAttrs.src.tag}";

I thought using `src.tag` may be better because it should be the tag.
