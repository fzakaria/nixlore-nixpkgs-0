From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm-tui: init at 0.5.2
Date: Mon, 30 Mar 2026 16:20:49 +0000
Message-ID: <505040.rc3010843128@nixpkgs.nixlore.dev>
In-Reply-To: <505040.patch.cb507eb1ce1f@nixpkgs.nixlore.dev>
References: <505040@nixpkgs.nixlore.dev> <505040.patch.cb507eb1ce1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505040#discussion_r3010843128
X-GitHub-Login: MiniHarinn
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

Did all the tests fail? If not, consider skipping the broken/flaky one instead of disabling all the tests altogether.
