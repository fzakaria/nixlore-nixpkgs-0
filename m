From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qlever: init at 0.5.46
Date: Wed, 22 Apr 2026 06:35:58 +0000
Message-ID: <512128.rc3122005633@nixpkgs.nixlore.dev>
In-Reply-To: <512128.patch.ad31310d8f71@nixpkgs.nixlore.dev>
References: <512128@nixpkgs.nixlore.dev> <512128.patch.ad31310d8f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128#discussion_r3122005633
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ql/qlever/package.nix b/pkgs/by-name/ql/qlever/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    s2 = fetchFromGitHub {
> +      owner = "google";
> +      repo = "s2geometry";
> +      rev = "5b5eccd54a08ae03b4467e79ffbb076d0b5f221e";
> +      hash = "sha256-VjgGcGgQlKmjUq+JU0JpyhOZ9pqwPcBUFEPGV9XoHc0=";
> +    };
> +  };
> +

Nixos test if possible.

Does qlever require using docker? I ask because of `docker stop qlever.ui.olympics` in your comment.
