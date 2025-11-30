From: "Granddave" <Granddave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegis-rs: init at 0.5.0
Date: Sun, 30 Nov 2025 11:04:01 +0000
Message-ID: <462318.rc2573586256@nixpkgs.nixlore.dev>
In-Reply-To: <462318.rc2573585102@nixpkgs.nixlore.dev>
References: <462318@nixpkgs.nixlore.dev> <462318.rc2573585102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462318#discussion_r2573586256
X-GitHub-Login: Granddave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegis-rs/package.nix b/pkgs/by-name/ae/aegis-rs/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +  cargoHash = "sha256-X3m4Sw0qj9VZlc3RJdXRDFiU/j1irm4K3BVlKzE3C2U=";
> +
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Aegis compatible OTP generator for the CLI";
> +    homepage = "https://github.com/Granddave/aegis-rs";
> +    license = lib.licenses.gpl3Only;

Oh, you're right. Pushed.
