From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sun, 02 Aug 2026 13:56:42 +0000
Message-ID: <548099.rc3699255005@nixpkgs.nixlore.dev>
In-Reply-To: <548099.rc3696414065@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.rc3696414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3699255005
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +      tag = null;
> +      hash = "sha256-laWNK7e3xFjW42smGyFJYrayg7AyRIz8WOhk4Ft/41I=";
> +    };
> +    pnpmDeps = oldAttrs.pnpmDeps.overrideAttrs {
> +      outputHash = "sha256-RUyjP9tJ9BrF23IvbvDujXFDn6be0ddxV5b4etMJDeg=";
> +    };
> +    env = oldAttrs.env // {
> +      TAURI_ENV_PLATFORM = "linux";

Good point, I'm going to make it work on darwin.
