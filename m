From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 12:23:42 +0000
Message-ID: <505237.rc4122089148@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc4119364874@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc4119364874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4122089148
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-rendering/package.nix b/pkgs/by-name/gz/gz-rendering/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    ];
> +
> +    nativeCheckInputs = [ python3 ];
> +
> +    checkInputs = [ gtest ];
> +
> +    # Requires GPU/display server (unavailable in Nix sandbox)
> +    doCheck = false;

Does it require a specific GPU, or just an interface with the display server? Having a specific GPU is a valid reason for not checking, but interacting with the display server only seems manageable. If a specific GPU is required, please specify which one.
