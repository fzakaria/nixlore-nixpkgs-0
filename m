From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rose-pine-gtk-theme: reinit at 2.2.0
Date: Wed, 30 Sep 2026 12:00:49 +0000
Message-ID: <568466.rc4144332247@nixpkgs.nixlore.dev>
In-Reply-To: <568466.patch.3af5dc50d4fb@nixpkgs.nixlore.dev>
References: <568466@nixpkgs.nixlore.dev> <568466.patch.3af5dc50d4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568466#discussion_r4144332247
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix b/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "rose-pine-gtk-theme";
> +  version = "2.2.0";
> +

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```

Hold on I forgot these were also required now
