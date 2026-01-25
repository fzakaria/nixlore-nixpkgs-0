From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darkmx: init at 1.42
Date: Sun, 25 Jan 2026 14:19:40 +0000
Message-ID: <483088.rc2725569543@nixpkgs.nixlore.dev>
In-Reply-To: <483088.patch.aff7e17033f0@nixpkgs.nixlore.dev>
References: <483088@nixpkgs.nixlore.dev> <483088.patch.aff7e17033f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483088#discussion_r2725569543
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darkmx/package.nix b/pkgs/by-name/da/darkmx/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  autoPatchelfHook,
> +  wrapGAppsHook3,
> +
> +  dbus-glib,
> +  gtk3,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```

Using `finalAttrs` seems to be more preferred, but it's also fine using `rec` (see #315337).
