From: "wduo87391" <wduo87391@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 16:29:59 +0000
Message-ID: <524799.rc3312287326@nixpkgs.nixlore.dev>
In-Reply-To: <524799.rc3312017549@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.rc3312017549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3312287326
X-GitHub-Login: wduo87391
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    cargo-tauri.hook
> +    pnpmConfigHook
> +    nodejs_24
> +    pnpm_10
> +    pkg-config
> +    jq
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook4;

I restricted the build to Linux because I was following the packaging example from the manual, and I was also worried that it might fail to build on Darwin. Clearly, I'm a beginner.
