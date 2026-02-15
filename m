From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfakto: init at 0.16.0-beta.5
Date: Sun, 15 Feb 2026 11:16:53 +0000
Message-ID: <489818.rc2809055095@nixpkgs.nixlore.dev>
In-Reply-To: <489818.patch.1da88c10c7e3@nixpkgs.nixlore.dev>
References: <489818@nixpkgs.nixlore.dev> <489818.patch.1da88c10c7e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489818#discussion_r2809055095
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfakto/package.nix b/pkgs/by-name/mf/mfakto/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    "LD=${stdenv.cc.targetPrefix}g++"
> +    "SHELL=${runtimeShell}"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/mfakto

This is now obsolete and must be removed.
