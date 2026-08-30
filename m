From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Sun, 30 Aug 2026 04:02:57 +0000
Message-ID: <557152.rc3888416231@nixpkgs.nixlore.dev>
In-Reply-To: <557152.rc3877496099@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev> <557152.rc3877496099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152#discussion_r3888416231
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  pname = "nix-easy-search";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Sh0rtRound-wq";
> +    repo = "NixEasySearch";
> +    rev = "v${version}";

holy grammer sorry abt that, better practice to use tag, as rev pulls the wrong thing somtimes (unless it should be rev, in which i have poorly looked over this)
