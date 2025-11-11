From: "the-mathematicaster" <the-mathematicaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cooklang-chef: init at version 0.10.2
Date: Tue, 11 Nov 2025 21:47:36 +0000
Message-ID: <460760.rc2515930471@nixpkgs.nixlore.dev>
In-Reply-To: <460760.rc2515742525@nixpkgs.nixlore.dev>
References: <460760@nixpkgs.nixlore.dev> <460760.rc2515742525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460760#discussion_r2515930471
X-GitHub-Login: the-mathematicaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cooklang-chef/package.nix b/pkgs/by-name/co/cooklang-chef/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Zheoni";
> +    repo = "cooklang-chef";
> +    rev = "v${version}";
> +    hash = "sha256-0Cu1fkcD8l1oea35eTv+FHwqRZxIYOCy5ytkJmSTLZc=";
> +  };
> +
> +  cargoLock.lockFile = "${src}/Cargo.lock";

Thank you for the instructions. I just pushed fixes to the three points you highlighted.
