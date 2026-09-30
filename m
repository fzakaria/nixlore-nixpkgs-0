From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: reinit at 2026-08-23
Date: Wed, 30 Sep 2026 12:29:20 +0000
Message-ID: <568455.rc4144558755@nixpkgs.nixlore.dev>
In-Reply-To: <568455.patch.87838abea369@nixpkgs.nixlore.dev>
References: <568455@nixpkgs.nixlore.dev> <568455.patch.87838abea369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568455#discussion_r4144558755
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-gtk-theme/package.nix b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  [ "1080p" "2k" "4k" ]
> +  grubScreens
> +
> +  stdenvNoCC.mkDerivation
> +  (finalAttrs: {
> +    inherit pname;
> +    version = "2026-08-23";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
