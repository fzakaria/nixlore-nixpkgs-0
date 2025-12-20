From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smoked-salmon: init at 0.9.7.4
Date: Sat, 20 Dec 2025 16:28:04 +0000
Message-ID: <472425.rc2637203220@nixpkgs.nixlore.dev>
In-Reply-To: <472425.rc2637001299@nixpkgs.nixlore.dev>
References: <472425@nixpkgs.nixlore.dev> <472425.rc2637001299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472425#discussion_r2637203220
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycambia/default.nix b/pkgs/development/python-modules/pycambia/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KyokoMiki";
> +    repo = "pycambia";
> +    rev = version;
> +    hash = "sha256-ZflLy6Qa4tBlPZkTya3ELu463qcnRcMS57a6FfHpSNE=";
> +  };
> +
> +  patches = [ ./add-Cargo.lock.patch ];

Good idea, saw you did that with `cambia` as well. Just created a PR: https://github.com/KyokoMiki/pycambia/pull/1.
