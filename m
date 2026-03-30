From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm-tui: init at 0.5.2
Date: Mon, 30 Mar 2026 22:52:30 +0000
Message-ID: <505040.rc3012577105@nixpkgs.nixlore.dev>
In-Reply-To: <505040.rc3010843128@nixpkgs.nixlore.dev>
References: <505040@nixpkgs.nixlore.dev> <505040.rc3010843128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505040#discussion_r3012577105
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helm-tui/package.nix b/pkgs/by-name/he/helm-tui/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MgpUIfSjljPGtvnNTOv2ZxDb8LYs/YFuWgWevmSyhQk=";
> +  };
> +
> +  vendorHash = "sha256-2uQswNCcJ+jtxEy3Nk3VWENCPOaGK8rhvbH9bHQfClE=";
> +
> +  # upstream tests are broken: keybinding assertions don't match actual keymaps
> +  doCheck = false;

You are right, I have just pushed a commit skipping only the failing ones. Thanks!
