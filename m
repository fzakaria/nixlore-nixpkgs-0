From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 26 Apr 2026 21:21:10 +0000
Message-ID: <513735.rc3144183686@nixpkgs.nixlore.dev>
In-Reply-To: <513735.rc3144156732@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.rc3144156732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3144183686
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-cli/default.nix b/pkgs/development/python-modules/unsloth-cli/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +    "trl"
> +    "tyro"
> +    "unsloth-zoo"
> +    "wheel"
> +    "xformers"
> +  ];
> +
> +  doCheck = false;

no, there is no version command nor other command show version. adde help command call check.
