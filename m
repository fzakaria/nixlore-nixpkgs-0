From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpwn-toolkit: init at 0.1.0-unstable-2026-08-20
Date: Sun, 30 Aug 2026 10:24:06 +0000
Message-ID: <555781.rc3889095146@nixpkgs.nixlore.dev>
In-Reply-To: <555781.patch.539de100526a@nixpkgs.nixlore.dev>
References: <555781@nixpkgs.nixlore.dev> <555781.patch.539de100526a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555781#discussion_r3889095146
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpwn-toolkit/package.nix b/pkgs/by-name/gp/gpwn-toolkit/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  rustPlatform,
> +  perl,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "gpwn-toolkit";
> +  version = "0-unstable-2026-08-20";

```suggestion
  version = "0.1.0-unstable-2026-08-20";
```

see https://github.com/gpwn-org/gpwn-toolkit/blob/main/Cargo.toml#L14
