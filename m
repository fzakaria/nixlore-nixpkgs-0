From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Wed, 19 Aug 2026 16:37:04 +0000
Message-ID: <519494.rc3814909068@nixpkgs.nixlore.dev>
In-Reply-To: <519494.patch.b13a2fd7bc88@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.patch.b13a2fd7bc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3814909068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoHash = "sha256-hNeCZPclwz2WMKnHsECBL0TduqkWsYhadEfsw54lGBg=";
> +
> +  env.RUSTFLAGS = "-C linker=wasm-ld";
> +  nativeBuildInputs = [ lld ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
```
