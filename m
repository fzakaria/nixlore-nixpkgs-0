From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thumper: init at 0.2.1
Date: Sat, 20 Dec 2025 16:31:12 +0000
Message-ID: <472319.rc2637204585@nixpkgs.nixlore.dev>
In-Reply-To: <472319.rc2636362544@nixpkgs.nixlore.dev>
References: <472319@nixpkgs.nixlore.dev> <472319.rc2636362544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472319#discussion_r2637204585
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumper/package.nix b/pkgs/by-name/th/thumper/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoHash = "sha256-m8B0+w0BddK8wQgaFfVUUPYdSDvqfs++A0a0WTIF5Qo=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "A tool to sync files from a local folder into a folder in a BunnyCDN Storage Zone";

Addressed in https://github.com/NixOS/nixpkgs/pull/472319/commits/854bc2305deaec5d5f282da9f6a78ac7961e4ba8
