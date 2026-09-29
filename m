From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 21:45:45 +0000
Message-ID: <568020.rc4138657432@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4138547310@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4138547310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4138657432
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.26.06-unstable-2026-06-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "Macaulay2";
> +    repo = "M2-emacs";
> +    rev = "ae882ab04da19f62c62462ef9604251a0b30a9f5";
> +    hash = "sha256-8qnPzLR616Oypb6YGUm1cVj8jd1QDdeajHkVaTaEnX4=";
> +  };

Oh, you used the same `rev` as I suggested.  Then it looks a bit weird to use an unstable version for that "released" `rev`.
