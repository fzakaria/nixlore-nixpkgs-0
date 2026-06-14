From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leviculum: init at 0.6.0
Date: Sun, 14 Jun 2026 21:04:19 +0000
Message-ID: <531781.rc3410241211@nixpkgs.nixlore.dev>
In-Reply-To: <531781.rc3410227198@nixpkgs.nixlore.dev>
References: <531781@nixpkgs.nixlore.dev> <531781.rc3410227198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531781#discussion_r3410241211
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leviculum/package.nix b/pkgs/by-name/le/leviculum/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  # Most of the tests are failing, I couldn't figure out how to fix them, so I disable them for now.
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckHookProgram = "${placeholder "out"}/bin/lnsd";

I'll fix it tomorrow
