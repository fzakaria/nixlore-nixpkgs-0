From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Tue, 11 Aug 2026 11:27:19 +0000
Message-ID: <545183.rc3757514094@nixpkgs.nixlore.dev>
In-Reply-To: <545183.r4905529319@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.r4905529319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3757514094
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pumpkin-mc/package.nix b/pkgs/by-name/pu/pumpkin-mc/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  nixosTests,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "pumpkin-mc";
> +  version = "0-unstable-2026-07-25";

```suggestion
  version = "0.1.0-unstable-2026-07-25";
```

https://github.com/Pumpkin-MC/Pumpkin/blob/master/Cargo.toml#L103

(optional)
(would need to adjust commit title too)
