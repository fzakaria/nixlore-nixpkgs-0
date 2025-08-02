From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.2.2 -> 1.3.8
Date: Sat, 02 Aug 2025 02:54:39 +0000
Message-ID: <430256.rc2249093464@nixpkgs.nixlore.dev>
In-Reply-To: <430256.rc2249092778@nixpkgs.nixlore.dev>
References: <430256@nixpkgs.nixlore.dev> <430256.rc2249092778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430256#discussion_r2249093464
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -98,12 +98,7 @@ in
> [...]
>  
> -    preInstall =
> -      (oldAttrs.preInstall or "")
> -      + lib.optionalString hostPlatform.isLinux ''
> -        mkdir -p bin
> -        ln -s ../cursor bin/cursor
> -      '';
> +    preInstall = (oldAttrs.preInstall or "");

I left it in there purely out of caution, will remove it.
