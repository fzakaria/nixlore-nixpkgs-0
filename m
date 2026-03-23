From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.15 -> 2.16
Date: Mon, 23 Mar 2026 07:15:56 +0000
Message-ID: <495033.rc2973276519@nixpkgs.nixlore.dev>
In-Reply-To: <495033.patch.52f1e7f6ac74@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev> <495033.patch.52f1e7f6ac74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033#discussion_r2973276519
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/VST/default.nix b/pkgs/development/coq-modules/VST/default.nix
> @@ -62,10 +64,10 @@ mkCoqDerivation {
> [...]
>    +
>      lib.optionalString
> -      (coq.coq-version != null && coq.coq-version != "dev" && lib.versions.isLe "8.20" coq.coq-version)
> +      (coq.coq-version != null && coq.coq-version != "dev" && lib.versions.isLe "9.1" coq.coq-version)
>        ''
>          substituteInPlace Makefile \
> -          --replace-fail 'COQVERSION= ' 'COQVERSION= 8.20.1 or-else 8.19.2 or-else 8.17.1 or-else 8.16.1 or-else 8.16.0 or-else 8.15.2 or-else 8.15.1 or-else '\
> +          --replace-fail 'COQVERSION= ' 'COQVERSION= 9.1.0 or-else 9.0.1 or-else 8.20.1 or-else 8.19.2 or-else 8.17.1 or-else 8.16.1 or-else 8.16.0 or-else 8.15.2 or-else 8.15.1 or-else '\

Coq 9.1 in nixpkgs is 9.1.1
```suggestion
          --replace-fail 'COQVERSION= ' 'COQVERSION= 9.1.1 or-else 9.0.1 or-else 8.20.1 or-else 8.19.2 or-else 8.17.1 or-else 8.16.1 or-else 8.16.0 or-else 8.15.2 or-else 8.15.1 or-else '\
```
