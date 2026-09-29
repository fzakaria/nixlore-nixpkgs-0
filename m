From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: 2.36.1 -> 2.37.0
Date: Tue, 29 Sep 2026 18:22:07 +0000
Message-ID: <568338.rc4136874103@nixpkgs.nixlore.dev>
In-Reply-To: <568338.patch.a5ef935896e3@nixpkgs.nixlore.dev>
References: <568338@nixpkgs.nixlore.dev> <568338.patch.a5ef935896e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568338#discussion_r4136874103
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
> @@ -0,0 +1,21 @@
> [...]
> +  inherit version nodejs;
> +
> +  src = "${src}/client";
> +
> +  npmDepsHash = "sha256-l7vdcggcVs9LYQ7DLumUUh67lxZ5giVMrtwUU6prfwI=";
> +
> +  # don't download the Cypress binary
> +  CYPRESS_INSTALL_BINARY = 0;

Maybe put this under `env.CYPRESS...`? Same for the node options
