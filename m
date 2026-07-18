From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: init at 1.0.143
Date: Sat, 18 Jul 2026 18:02:29 +0000
Message-ID: <524065.rc3608890032@nixpkgs.nixlore.dev>
In-Reply-To: <524065.patch.a4702f0b5a03@nixpkgs.nixlore.dev>
References: <524065@nixpkgs.nixlore.dev> <524065.patch.a4702f0b5a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524065#discussion_r3608890032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      "$NIX_BUILD_TOP/$sourceRoot/.codex-plugin" \
> +      "$NIX_BUILD_TOP/$sourceRoot/bin" \
> +      "$NIX_BUILD_TOP/$sourceRoot/configs" \
> +      "$NIX_BUILD_TOP/$sourceRoot/hooks" \
> +      "$NIX_BUILD_TOP/$sourceRoot/insight" \
> +      "$NIX_BUILD_TOP/$sourceRoot/scripts" \
> +      "$NIX_BUILD_TOP/$sourceRoot/skills" \
> +      $out/lib/context-mode/

Please use relativ paths.
