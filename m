From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegis-rs: init at 0.5.0
Date: Sun, 30 Nov 2025 11:01:25 +0000
Message-ID: <462318.rc2573585102@nixpkgs.nixlore.dev>
In-Reply-To: <462318.patch.6ab57d621e61@nixpkgs.nixlore.dev>
References: <462318@nixpkgs.nixlore.dev> <462318.patch.6ab57d621e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462318#discussion_r2573585102
X-GitHub-Login: chillcicada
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

```suggestion
    license = lib.licenses.gpl3Plus;
```

According to [Cargo.toml](https://github.com/Granddave/aegis-rs/blob/master/Cargo.toml#L5) and [LICENSE](https://github.com/Granddave/aegis-rs/blob/master/LICENSE), the license should be `gpl3Plus` instead of `gpl3Only`
