From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 12:48:09 +0000
Message-ID: <505237.rc4122309243@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4122309243
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-sim/package.nix b/pkgs/by-name/gz/gz-sim/package.nix
> @@ -0,0 +1,306 @@
> [...]
> +            "${placeholder "out"}/share/gz"
> +            "${gz-msgs}/share/gz"
> +            "${gz-transport}/share/gz"
> +            "${gz-gui}/share/gz"
> +            "${gz-plugin}/share/gz"
> +            "${gz-fuel-tools}/share/gz"
> +          ]
> +        }

Why exactly wouldn't `nativeBuildInputs` not work in this case?
