From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fish-scripting: init at 0-unstable-2024-09-19
Date: Wed, 22 Apr 2026 19:01:04 +0000
Message-ID: <512482.rc3126283346@nixpkgs.nixlore.dev>
In-Reply-To: <512482.patch.4382d5e7777a@nixpkgs.nixlore.dev>
References: <512482@nixpkgs.nixlore.dev> <512482.patch.4382d5e7777a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512482#discussion_r3126283346
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fish-scripting.nix b/pkgs/shells/fish/plugins/fish-scripting.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Fish abbreviations for some scripting commands";
> +    homepage = "https://github.com/lewisacidic/fish-scripting";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ui-1 ];
> +  };

Huh. I wonder why both fish plugins and `buildFishPlugin` both don't set `meta.platforms`? But I guess that's not up to you to fix right now.
