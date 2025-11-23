From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 23 Nov 2025 14:15:12 +0000
Message-ID: <460390.rc2554108937@nixpkgs.nixlore.dev>
In-Reply-To: <460390.rc2554093307@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.rc2554093307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2554108937
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +
> +  configurePhase = ''
> +    touch README.md

What fails?
