From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Fri, 09 Jan 2026 13:00:56 +0000
Message-ID: <452978.rc2676118518@nixpkgs.nixlore.dev>
In-Reply-To: <452978.rc2676016245@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev> <452978.rc2676016245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#discussion_r2676118518
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = steel.meta // {
> +    description = "Steel language server";
> +    maintainers = steel.meta.maintainers ++ [ lib.maintainers.higherorderlogic ];
> +    mainProgram = "steel-language-server";
> +  };
> +}

This was intentionally left out in the latest rebase, since as mentioned in the upstream PR, I'm not sure if splitting up the lib dir between derivation is a good idea.
