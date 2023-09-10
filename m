From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Sun, 10 Sep 2023 09:37:18 +0000
Message-ID: <254299.rc1320735232@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1320729681@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1320729681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1320735232
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/obj2voxel/default.nix b/pkgs/tools/graphics/obj2voxel/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    }
> +  ).overrideAttrs (
> +    _: {
> +      GIT_CONFIG_COUNT = 1;
> +      GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
> +      GIT_CONFIG_VALUE_0 = "git@github.com:";
> +    }
> +  );

Ok, then lets keep it. Maybe it will be adapted in fetchgit itself one day.
