From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcan: init at v1.1.1
Date: Sun, 14 Jun 2026 07:42:46 +0000
Message-ID: <531350.rc3409201501@nixpkgs.nixlore.dev>
In-Reply-To: <531350.rc3407975755@nixpkgs.nixlore.dev>
References: <531350@nixpkgs.nixlore.dev> <531350.rc3407975755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531350#discussion_r3409201501
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcan/package.nix b/pkgs/by-name/gc/gcan/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "gcan";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-3CjET/fLEEyEBsZb0KUXpL70LmSatJDtAcOzGKiBe9E=";
> +  };
> +
> +  cargoHash = "sha256-BVFKBizDSYsz46ESKCLN9jdcEhiYNxQGbG9LSkvNERo=";
> +
> +  passthru.tests.version = testers.testVersion { package = gcan; };

It was bumped i just die not push enough commits. thank you for pointing it out! fixed.
