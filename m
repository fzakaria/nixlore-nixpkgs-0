From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ev-cmd: init at 1.0.1
Date: Tue, 21 Jul 2026 21:29:04 +0000
Message-ID: <486822.rc3625831164@nixpkgs.nixlore.dev>
In-Reply-To: <486822.patch.cce4789f2ee8@nixpkgs.nixlore.dev>
References: <486822@nixpkgs.nixlore.dev> <486822.patch.cce4789f2ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486822#discussion_r3625831164
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/ev-cmd/package.nix b/pkgs/by-name/ev/ev-cmd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ev-cmd";
> +  version = "1.0.1";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
This is now required for new packages
