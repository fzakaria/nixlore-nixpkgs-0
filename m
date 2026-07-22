From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-guard: init at 0.12.0
Date: Wed, 22 Jul 2026 00:13:02 +0000
Message-ID: <544376.rc3626537233@nixpkgs.nixlore.dev>
In-Reply-To: <544376@nixpkgs.nixlore.dev>
References: <544376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544376#discussion_r3626537233
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diesel-guard/package.nix b/pkgs/by-name/di/diesel-guard/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = diesel-guard; };
> +  };
> +
> +  meta = {

Do you have a decent guess for `meta.platforms`?  The upstream seems to suggest `lib.platforms.unix`.
