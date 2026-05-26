From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 26 May 2026 18:38:49 +0000
Message-ID: <524473.rc3306051561@nixpkgs.nixlore.dev>
In-Reply-To: <524473.rc3305998679@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev> <524473.rc3305998679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#discussion_r3306051561
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ldflags="-s -w"
> +    ldflags+=" -X github.com/crmne/hyprmoncfg/internal/buildinfo.Version=${finalAttrs.version}"
> +    ldflags+=" -X github.com/crmne/hyprmoncfg/internal/buildinfo.Commit=509f68e"
> +    ldflags+=" -X github.com/crmne/hyprmoncfg/internal/buildinfo.Date=unknown"

The lines brokes when you pushed. It reference all the ldflags lines
