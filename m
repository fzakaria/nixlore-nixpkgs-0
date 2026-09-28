From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 11:42:46 +0000
Message-ID: <505237.rc4121737162@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc4119323503@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc4119323503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4121737162
X-GitHub-Login: Guelakais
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

Do we know that gazebosim works on bsd flawlessly? official gazebo website only supports Windows, linux and mac. https://gazebosim.org/docs/latest/getstarted/
