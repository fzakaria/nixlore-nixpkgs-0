From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] web-apps: init at 2.0.1
Date: Sat, 01 Nov 2025 13:36:17 +0000
Message-ID: <457517.rc2483727322@nixpkgs.nixlore.dev>
In-Reply-To: <457517.patch.295d5731b093@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev> <457517.patch.295d5731b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517#discussion_r2483727322
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    owner = "cosmic-utils";
> +    repo = "web-apps";
> +    rev = "2.0.1";
> +    hash = "sha256-vWEa6mSK8lhqHRU/Zgi2HUGIs37G7E28AEEWj7TSaPc=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

why did you decide to vendor the lockfile, when the upstream already has one?
