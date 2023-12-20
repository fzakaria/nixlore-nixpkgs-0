From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Wed, 20 Dec 2023 06:18:01 +0000
Message-ID: <254299.rc1432293246@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1429172927@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1429172927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1432293246
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      rev = "refs/tags/v${finalAttrs.version}";
> +      fetchSubmodules = true;
> +      hash = "sha256-FkGQjYm15le1Na+2U1TgK4nNOZNs5bME5J87pjVFpDs=";
> +    }
> +  ).overrideAttrs (
> +    _: {
> +      GIT_CONFIG_COUNT = 1;
> +      GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";

Good idea, done: https://github.com/Eisenwave/obj2voxel/pull/9

For the time being, the workaround might still be necessary.
