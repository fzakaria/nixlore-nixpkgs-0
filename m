From: "mihakrumpestar" <mihakrumpestar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] panix: init at 0.9.2
Date: Tue, 08 Sep 2026 17:45:21 +0000
Message-ID: <559611.rc3960681322@nixpkgs.nixlore.dev>
In-Reply-To: <559611.rc3959164341@nixpkgs.nixlore.dev>
References: <559611@nixpkgs.nixlore.dev> <559611.rc3959164341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559611#discussion_r3960681322
X-GitHub-Login: mihakrumpestar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panix/package.nix b/pkgs/by-name/pa/panix/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    repo = "panix";
> +    rev = "v${version}";
> +    hash = "sha256-1dHxDPJ76LGxqm8/5qoC8d63J6faPvj//FiUlj8jisg=";
> +  };
> +
> +  subPackages = [ "cmd/panix" ];
> +
> +  flags = [ "-trimpath" ];

I checked and it is indeed already applied by default by the module.
