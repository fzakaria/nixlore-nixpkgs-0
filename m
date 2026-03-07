From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Sat, 07 Mar 2026 14:39:53 +0000
Message-ID: <496253.rc2899831451@nixpkgs.nixlore.dev>
In-Reply-To: <496253.rc2891568745@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.rc2891568745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2899831451
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -22,133 +19,86 @@
> [...]
> -
> -    nativeInstallCheckInputs = [
> -      versionCheckHook
> -    ];
> -    versionCheckProgram = "${placeholder "out"}/bin/hx";
> -    doInstallCheck = true;
> +    inherit (helix-unwrapped) version meta;
> +    nativeBuildInputs = [ makeWrapper ];

Done
