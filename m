From: "gusjengis" <gusjengis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprlog: init at 0.1.0
Date: Wed, 14 Jan 2026 05:44:29 +0000
Message-ID: <479935.rc2689042486@nixpkgs.nixlore.dev>
In-Reply-To: <479935.rc2689029812@nixpkgs.nixlore.dev>
References: <479935@nixpkgs.nixlore.dev> <479935.rc2689029812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479935#discussion_r2689042486
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "hyprlog";
> +    rev = "v${version}";
> +    hash = "sha256-nHTUa7UpdlsO4TUrQfGo82KlgXkG3RxC9iyfiDOmOyQ=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";
> +  };

Cargo Hash is another way to point to a specific lock file? Is this preferred because I could move a tag to a different commit?
