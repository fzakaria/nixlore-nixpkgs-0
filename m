From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Sun, 06 Dec 2026 13:24:17 +0000
Message-ID: <432725.rc4816953012@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4816953012
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    changelog = "https://github.com/gazebosim/gz-tools/blob/${finalAttrs.src.tag}/Changelog.md";
> +    description = "Gazebo Sim tools collection";
> +    homepage = "https://gazebosim.org/";
> +    downloadPage = "https://github.com/gazebosim/gz-tools";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +    platforms = lib.platforms.all;
> +    mainProgram = "gz";

The commit message should be prefixed with `gz-tools:` as that's the _attribute_ you add to Nixpkgs. Also, if you had happened to change multiple attributes, the correct commit message syntax is with `{` brackets.
