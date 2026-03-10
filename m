From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Tue, 10 Mar 2026 08:50:42 +0000
Message-ID: <496253.rc2910251514@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2910251514
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,12 +1,10 @@
> [...]
> -  gitMinimal,
> -  installShellFiles,
> -  versionCheckHook,
> +  symlinkJoin,
>    runCommand,
> +  makeBinaryWrapper,
> +  helix-unwrapped,
> +  grammars ? null,

add some comment on what it does / how to override
