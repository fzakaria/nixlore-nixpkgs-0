From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: init at 3.15.0
Date: Wed, 27 May 2026 09:15:11 +0000
Message-ID: <524489.rc3309793392@nixpkgs.nixlore.dev>
In-Reply-To: <524489.rc3307781651@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev> <524489.rc3307781651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489#discussion_r3309793392
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    pnpm = pnpm_10;
> +    fetcherVersion = 3;
> +    hash = "sha256-Vs+/KLICqciF7dnC3iRH9TFzNCtXDgOkWFPLxdwA0rE=";
> +  };
> +
> +  postPatch = ''
> +    # rustPlatform builds with nixpkgs rustc; ignore upstream channel pin.
> +    rm -f rust-toolchain.toml

Removed as it isn't needed anymore
