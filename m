From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 15:50:18 +0000
Message-ID: <496253.rc2884574398@nixpkgs.nixlore.dev>
In-Reply-To: <496253.rc2884388552@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.rc2884388552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2884574398
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,12 +1,10 @@
> [...]
> -  gitMinimal,
> -  installShellFiles,
> -  versionCheckHook,
> +  stdenv,
>    runCommand,
> +  makeWrapper,
> +  helix-unwrapped,
> +  grammers ? [ ],

Also I think I would prefer `null` as default, using `[]` as "all the grammars" and `[ a b c ]` for only grammars for `a`, `b` and `c` is counterintuitive IMO.
