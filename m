From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less-unstable: init at 712
Date: Thu, 16 Apr 2026 13:36:56 +0000
Message-ID: <510218.rc3093579707@nixpkgs.nixlore.dev>
In-Reply-To: <510218.patch.1da9d90af9a9@nixpkgs.nixlore.dev>
References: <510218@nixpkgs.nixlore.dev> <510218.patch.1da9d90af9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510218#discussion_r3093579707
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less-unstable/package.nix b/pkgs/by-name/le/less-unstable/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gwsw";
> +    repo = "less";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-//et0thRbNtzlIcZEKx0if33MKIZ+jEjdUHxpaJkTWo=";
> +  };
> +
> +  sourceRoot = "source";

This is redundant I think
