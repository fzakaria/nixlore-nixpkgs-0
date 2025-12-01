From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-run: init at 0.1.0.0-alpha.2
Date: Mon, 01 Dec 2025 18:44:54 +0000
Message-ID: <464655.rc2578236774@nixpkgs.nixlore.dev>
In-Reply-To: <464655.patch.99c5f4493865@nixpkgs.nixlore.dev>
References: <464655@nixpkgs.nixlore.dev> <464655.patch.99c5f4493865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464655#discussion_r2578236774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-run/nix-run.nix b/pkgs/by-name/ni/nix-run/nix-run.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nix-derivation,
> +  process,
> +  relude,
> +  unix,
> +}:
> +mkDerivation {
> +  pname = "nix-run";
> +  version = "0.1.0.0-unstable-2025-10-29";

```suggestion
  version = "0-unstable-2025-10-29";
```
there is no release, so we need to use this according to the docs.
