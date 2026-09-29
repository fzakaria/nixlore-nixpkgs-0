From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 01:58:15 +0000
Message-ID: <568020.rc4128854087@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128581006@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128581006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128854087
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/macaulay2/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/macaulay2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  macaulay2,
> +}:
> +melpaBuild (finalAttrs: {
> +  pname = "macaulay2";
> +  ename = "M2";
> +
> +  # the version can't contain numbers that start with 0 (e.g. 06)
> +  version = "1.26.6";

Okay, I'll just use an unstable version for now. I've also confirmed that if/when they split the two packages entirely, the emacs one will get tagged releases.
