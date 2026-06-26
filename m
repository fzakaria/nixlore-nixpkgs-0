From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Fri, 26 Jun 2026 02:34:22 +0000
Message-ID: <532842.rc3478816990@nixpkgs.nixlore.dev>
In-Reply-To: <532842.patch.9d27e438e50c@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev> <532842.patch.9d27e438e50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#discussion_r3478816990
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lore/package.nix b/pkgs/by-name/lo/lore/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +    installShellFiles
> +  ];
> +
> +  cargoBuildFlags = [
> +    "--package=lore-client"
> +    "--package=lore-server"

```suggestion
    "--package=lore-server"
    "--package=lore"
```

Is this possible? That way we also get liblore.so.
