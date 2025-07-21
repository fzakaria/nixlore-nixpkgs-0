From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcping-rs: init at 1.2.18
Date: Mon, 21 Jul 2025 02:13:54 +0000
Message-ID: <425909.rc2218075992@nixpkgs.nixlore.dev>
In-Reply-To: <425909.patch.3d0a214d1e98@nixpkgs.nixlore.dev>
References: <425909@nixpkgs.nixlore.dev> <425909.patch.3d0a214d1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425909#discussion_r2218075992
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoHash = "sha256-INbXvNfn3vmXzZgaDUwl1wgbQ2wVQcCP0ZV2dpZedQY=";
> +
> +  checkFlags = [
> +    # This test requires external network access
> +    "--skip=resolve_domain"
> +  ];
> +
> +  passthru.updateScript = lib.gitUpdater { };

```suggestion
  passthru.updateScript = nix-update-script { };
```
