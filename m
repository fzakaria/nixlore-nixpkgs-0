From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 06:55:11 +0000
Message-ID: <505237.rc4119354757@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.458c4cf6dca1@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.458c4cf6dca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4119354757
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-rendering/package.nix b/pkgs/by-name/gz/gz-rendering/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      gz-common
> +      gz-math
> +      gz-plugin
> +      eigen
> +      libGL
> +      ogre-next-2
> +      spdlog
> +    ];

This is a *lot* of propagated inputs with no explanation for why they are propagated
