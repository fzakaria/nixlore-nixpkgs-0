From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Wed, 09 Dec 2026 15:41:58 +0000
Message-ID: <599253.rc4859180365@nixpkgs.nixlore.dev>
In-Reply-To: <599253.patch.c1944ab6c6dc@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.patch.c1944ab6c6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4859180365
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209154158.uAOt50cUAs9QvYLSOTk2t-Rtp6-rPbe4GCxRBACtaAE@z>

> diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-Yzi/M5QzXaAMh/WXr9SRNJHnjBxVu/Ygir/x3IHH5mk=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];

(nonblocking) better fit in `build-system`
