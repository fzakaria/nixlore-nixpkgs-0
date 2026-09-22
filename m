From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 11:18:12 +0000
Message-ID: <505237.rc4071007247@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.cedf3f5f8256@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.cedf3f5f8256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4071007247
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    tag = "${versionPrefix}_${finalAttrs.version}";
> +    hash = "sha256-xMFJylj7OnDc7zVWiI4a/mvNpu9scz83F3bGopCt8l8=";
> +  };
> +
> +  patches = [
> +    # Use a relative path to find the backward library instead of relying on
> +    # LD_LIBRARY_PATH/DYLD_LIBRARY_PATH or absolute paths
> +    # TODO: Remove after update to > 2.0.3

what's different after 2.0.3?
