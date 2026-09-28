From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 13:03:33 +0000
Message-ID: <505237.rc4122451262@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.1d7cc45e9db4@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.1d7cc45e9db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4122451262
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-transport/package.nix b/pkgs/by-name/gz/gz-transport/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    propagatedBuildInputs = [
> +      gz-msgs
> +      gz-utils
> +      protobuf
> +      zeromq
> +      cppzmq
> +      sqlite
> +    ]

Try adding them to either the `nativeBuildInputs` or the `buildInputs`. Dependency propagation means that the dependencies are dependent on each other throughout the build process.
