From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Fri, 28 Aug 2026 02:39:07 +0000
Message-ID: <557152.rc3877507865@nixpkgs.nixlore.dev>
In-Reply-To: <557152.patch.47bf29275f97@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev> <557152.patch.47bf29275f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152#discussion_r3877507865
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

not sure whats going on here, is this meant to be null? if this is meant to be null its fine (or maybe you can remove it?) 
```suggestion
  vendorHash = "HASH-HERE";
```
