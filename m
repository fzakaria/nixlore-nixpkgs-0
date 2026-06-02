From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Tue, 02 Jun 2026 18:46:17 +0000
Message-ID: <519119.rc3343634108@nixpkgs.nixlore.dev>
In-Reply-To: <519119.rc3343533546@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev> <519119.rc3343533546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#discussion_r3343634108
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-0YvtfzfuHBK6bhPQNLC44b6UpumRwkjmZj0B94dbqvM=";
> +  };
> +
> +  # Upstream lockfile is missing resolved URLs for most packages
> +  # (https://github.com/npm/cli/issues/6301)
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

its a fair concern i just saw https://github.com/cryptpad/cryptpad/pull/2296 referenced in the issue you linked. but i don't have issue with doing it this way.
