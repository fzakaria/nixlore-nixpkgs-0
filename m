From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Fri, 02 Oct 2026 10:08:56 +0000
Message-ID: <432725.rc4164780759@nixpkgs.nixlore.dev>
In-Reply-To: <432725.rc3109970200@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.rc3109970200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4164780759
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pkg-config
> +    coreutils # For env
> +  ];
> +
> +  buildInputs = [ gz-cmake ];
> +
> +  # Disable automatic shebang patching since we'll do it manually
> +  dontPatchShebangs = true;

done
