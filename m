From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 21:55:29 +0000
Message-ID: <568020.rc4138741675@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4138547310@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4138547310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4138741675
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

> I'd rather pull the unstable part off

That's what I am trying to suggest.

> but I wasn't sure if that was fine since it's being pulled from a specific rev

Yeah.  It's a bit unfortunate upstream does not tag releases.  So there are arguments for both stable and unstable versions.  That's why I marked this suggestion as "non-blocking" which means feel free to ignore it.
