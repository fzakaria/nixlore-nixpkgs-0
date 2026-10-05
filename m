From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 05 Oct 2026 20:41:20 +0000
Message-ID: <506976.rc4188557296@nixpkgs.nixlore.dev>
In-Reply-To: <506976.r5420221544@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.r5420221544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4188557296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradient-frontend/package.nix b/pkgs/by-name/gr/gradient-frontend/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    pnpm
> +    pnpmConfigHook
> +  ];
> +
> +  # The prebuilt `sass-embedded` Dart binary cannot run in the sandbox.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bi/bitwarden-desktop/package.nix#L117
