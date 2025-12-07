From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] startup-disk: init at 0.1.5
Date: Sun, 07 Dec 2025 12:13:55 +0000
Message-ID: <468068.rc2596267835@nixpkgs.nixlore.dev>
In-Reply-To: <468068.patch.dd555f5554ee@nixpkgs.nixlore.dev>
References: <468068@nixpkgs.nixlore.dev> <468068.patch.dd555f5554ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468068#discussion_r2596267835
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/startup-disk/package.nix b/pkgs/by-name/st/startup-disk/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  fetchFromGitLab,
> +  nix-update-script,
> +  pkg-config,
> +  libadwaita,
> +  gtk4,
> +  glib,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```

... and use `finalAttrs.version` below accordingly

See https://github.com/NixOS/nixpkgs/issues/293452
