From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 12:18:13 +0000
Message-ID: <505237.rc4122037786@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc4119354757@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc4119354757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4122037786
X-GitHub-Login: Guelakais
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

["Propagated dependencies should be used with care, because they obscure the actual build inputs of dependent derivations and cause side effects through setup hooks. This can lead to conflicting dependencies that cannot easily be resolved."](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-propagated)
