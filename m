From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 1.11.3-19358
Date: Fri, 08 Aug 2025 04:57:00 +0000
Message-ID: <427676.rc2261934122@nixpkgs.nixlore.dev>
In-Reply-To: <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
References: <427676@nixpkgs.nixlore.dev> <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427676#discussion_r2261934122
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    #   Info.plist:com.apple.macl
> +    #
> +    # These bogus files corrupt the .app bundle and prevent it from launching.
> +    # Delete them to restore proper behavior.
> +    find OrbStack.app -name '*:com.apple.*' -delete
> +
> +    mkdir -p "$out/Applications"
> +    cp -R OrbStack.app "$out/Applications"

Use `install` instead
