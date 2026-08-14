From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upki: init at 0.1.0-beta.3
Date: Fri, 14 Aug 2026 14:42:46 +0000
Message-ID: <550386.rc3784698734@nixpkgs.nixlore.dev>
In-Reply-To: <550386.patch.18f3bdf865f7@nixpkgs.nixlore.dev>
References: <550386@nixpkgs.nixlore.dev> <550386.patch.18f3bdf865f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550386#discussion_r3784698734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "upki";
> +  version = "1.0.0-beta.3";
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +

```suggestion

  outputs = [ "out" "dev" ];

```
