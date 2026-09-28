From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 13:02:09 +0000
Message-ID: <505237.rc4122438541@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc4119323503@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc4119323503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4122438541
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-fuel-tools/package.nix b/pkgs/by-name/gz/gz-fuel-tools/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    };
> +
> +    meta = {
> +      description = "Client library and command line tools for interacting with Gazebo Fuel servers";
> +      homepage = "https://github.com/gazebosim/gz-fuel-tools";
> +      changelog = "https://github.com/gazebosim/gz-fuel-tools/blob/${finalAttrs.src.tag}/Changelog.md";
> +      license = lib.licenses.asl20;
> +      platforms = lib.platforms.linux ++ lib.platforms.darwin;

Generally speaking, if there's nothing that it depends on that's specific to linux/darwin, it'll compile and probably work on any platform. I'd recommend assuming that it works until proven otherwise rather than the alternative in this case.
