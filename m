From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 06:59:46 +0000
Message-ID: <505237.rc4119384042@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4119384042
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-fuel-tools/package.nix b/pkgs/by-name/gz/gz-fuel-tools/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      curl
> +      gz-common
> +      gz-msgs
> +      gz-tools
> +      jsoncpp
> +      libyaml
> +      tinyxml-2
> +    ];

These are a lot of propagated inputs with no explanation for why they are propagated. Make sure these packages' propagation is in fact necessary in all cases. Applies to all the new packages added in this PR.
