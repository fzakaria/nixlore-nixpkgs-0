From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zuki-themes: reinit at 4.0-unstable-2026-10-01
Date: Wed, 30 Sep 2026 12:05:53 +0000
Message-ID: <568463.rc4144371241@nixpkgs.nixlore.dev>
In-Reply-To: <568463.patch.84a2840a9bd0@nixpkgs.nixlore.dev>
References: <568463@nixpkgs.nixlore.dev> <568463.patch.84a2840a9bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568463#discussion_r4144371241
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zuki-themes/package.nix b/pkgs/by-name/zu/zuki-themes/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  gdk-pixbuf,
> +  librsvg,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zuki-themes";
> +  version = "4.0";
> +

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
