From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:37:10 +0000
Message-ID: <505237.rc4068482945@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068482945
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-fuel-tools/package.nix b/pkgs/by-name/gz/gz-fuel-tools/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  patches = [
> +    # Upstream bug: the test YAML config points library_path at src/cmd/cmdfuel11
> +    # instead of the generated Ruby script in test/lib/ruby/gz/cmdfuel11.
> +    # Also switch to configure_file + file(GENERATE) so $<CONFIG> is resolved.
> +    # https://github.com/gazebosim/gz-fuel-tools/pull/501
> +    ./patches/pr-501.patch
> +  ];

This is merged so it can be fetchpatch'd
