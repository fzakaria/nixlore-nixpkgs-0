From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smoked-salmon: init at 0.9.7.4
Date: Sat, 20 Dec 2025 10:00:08 +0000
Message-ID: <472425.rc2637001299@nixpkgs.nixlore.dev>
In-Reply-To: <472425.patch.2c62f010f900@nixpkgs.nixlore.dev>
References: <472425@nixpkgs.nixlore.dev> <472425.patch.2c62f010f900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472425#discussion_r2637001299
X-GitHub-Login: ambroisie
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

I'd encourage trying to get upstream to merge a PR adding a lock file.
