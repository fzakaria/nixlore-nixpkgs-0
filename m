From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] posy-cursors-hyprcursor: init at 1.3
Date: Sun, 27 Jul 2025 14:46:31 +0000
Message-ID: <428842.rc2234016627@nixpkgs.nixlore.dev>
In-Reply-To: <428842.patch.37056151a93a@nixpkgs.nixlore.dev>
References: <428842@nixpkgs.nixlore.dev> <428842.patch.37056151a93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428842#discussion_r2234016627
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posy-cursors-hyprcursor/package.nix b/pkgs/by-name/po/posy-cursors-hyprcursor/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Morxemplum";
> +    repo = "posys-cursor-scalable";
> +    tag = "v${version}";
> +    hash = "sha256-tbNMFTam2msn3z+COLr/CWXEVIuLR/6o/uaNF3kzs38=";
> +  };
> +

`strictDeps = true;`
