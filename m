From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplift: init at 2.26.0
Date: Wed, 06 Aug 2025 00:42:16 +0000
Message-ID: <431097.rc2255605781@nixpkgs.nixlore.dev>
In-Reply-To: <431097.rc2255545932@nixpkgs.nixlore.dev>
References: <431097@nixpkgs.nixlore.dev> <431097.rc2255545932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431097#discussion_r2255605781
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uplift/package.nix b/pkgs/by-name/up/uplift/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "-w"
> +    "-X=github.com/gembaadvantage/uplift/internal/version.version=${tag}"
> +    "-X=github.com/gembaadvantage/uplift/internal/version.gitCommit=${tag}"
> +    "-X=github.com/gembaadvantage/uplift/internal/version.gitBranch=main"
> +    "-X=github.com/gembaadvantage/uplift/internal/version.buildDate=1970-01-01T00:00:00Z"
> +  ];
> +
> +  doCheck = false;

It could be nice to only toggle of the failing tests, to still have some tests going. Of course if most of the tests are failing it wouldn't be worth it
