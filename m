From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 17:35:44 +0000
Message-ID: <496253.rc2885145318@nixpkgs.nixlore.dev>
In-Reply-To: <496253.rc2884378835@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.rc2884378835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2885145318
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      installShellFiles
> +      mdbook
> +    ];
> +
> +    env = {
> +      # disable fetching and building of tree-sitter grammars in the helix-term build.rs
> +      HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
> +      HELIX_DEFAULT_RUNTIME = "${runtimeDir}";

Ok, at this point please also delete `queries` and keep only what we really need.
