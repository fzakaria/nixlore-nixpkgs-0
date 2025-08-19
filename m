From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-nerdy: init at 0.0.8
Date: Tue, 19 Aug 2025 04:52:53 +0000
Message-ID: <434862.rc2284054347@nixpkgs.nixlore.dev>
In-Reply-To: <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev> <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862#discussion_r2284054347
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  glib,
> +  cairo,
> +  pango,
> +}:
> +rustPlatform.buildRustPackage {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
this way you can reuse attributes
