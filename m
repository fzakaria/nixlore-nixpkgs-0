From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:37:34 +0000
Message-ID: <505237.rc4068484405@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068484405
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-fuel-tools/package.nix b/pkgs/by-name/gz/gz-fuel-tools/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    "UNIT_Interface_TEST"
> +    "UNIT_gz_TEST"
> +    "UNIT_gz_src_TEST"
> +  ];
> +
> +  preCheck = ''
> +    # Some test cases use $HOME.
> +    export HOME=$(mktemp -d)

Again, `writableTmpDirAsHomeHook`
