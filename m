From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sun, 18 Jan 2026 12:17:36 +0000
Message-ID: <480523.rc2702367371@nixpkgs.nixlore.dev>
In-Reply-To: <480523.rc2696849642@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.rc2696849642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2702367371
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +          gdu
> +        ]
> +      }"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.help = runCommand "mole-cleaner-test" { } ''

use writableTmpDirAsHomeHook and versionCheckKeepEnvironment = [ "HOME" ];
