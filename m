From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sun, 07 Sep 2025 14:31:43 +0000
Message-ID: <440950.rc2328709335@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.a3b4bdbb8481@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.a3b4bdbb8481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2328709335
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs = [
> +    libinput
> +    openssl
> +    udev
> +  ];
> +
> +  passthru.updateScript = nix-update-script {

Given that `cosmic-initial-setup` is being added to the system packages by default (in the module), please add the `nixosTests` in the `passthru` here too. Thank you.
