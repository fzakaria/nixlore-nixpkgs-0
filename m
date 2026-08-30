From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Sun, 30 Aug 2026 03:58:03 +0000
Message-ID: <557152.rc3888407983@nixpkgs.nixlore.dev>
In-Reply-To: <557152.rc3877507865@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev> <557152.rc3877507865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152#discussion_r3888407983
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Sh0rtRound-wq";
> +    repo = "NixEasySearch";
> +    rev = "v${version}";
> +    hash = "sha256-LvWXZlTUVVJpcjKdVDojyuw246RgOm9dDh9LgWAT49I=";
> +  };
> +
> +  vendorHash = null;

yup, seems normal, just built a go package myself and had to do the same, no problem here
