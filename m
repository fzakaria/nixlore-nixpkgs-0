From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob-nvim: init at 4.1.6
Date: Thu, 11 Dec 2025 20:48:50 +0000
Message-ID: <469880.rc2612021522@nixpkgs.nixlore.dev>
In-Reply-To: <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev> <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880#discussion_r2612021522
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bob-nvim/package.nix b/pkgs/by-name/bo/bob-nvim/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-XI/oNGKLXQ/fpB6MojhTsEgmmPH1pHECD5oZgc1r4rQ=";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  cargoHash = "sha256-YSZcYTGnMnN/srh8Z15toq+GIyRKfFd+pGkFQl5gCuo=";
> +
> +  doCheck = false;

It should ideally be documented why `doCheck` is disabled
