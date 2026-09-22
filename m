From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 10:55:22 +0000
Message-ID: <505237.rc4070847485@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4070847485
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-common/package.nix b/pkgs/by-name/gz/gz-common/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    repo = "gz-common";
> +    tag = "${versionPrefix}_${finalAttrs.version}";
> +    hash = "sha256-0+C2gvX7vF/8DbRfX0rftbrYydO6zHYXAhWDe3YXWcs=";
> +  };
> +
> +  patches = [
> +    # Replace FreeImage with STB image headers (vendored).
> +    # TODO: Remove after update to > 7.1.1

Why?
