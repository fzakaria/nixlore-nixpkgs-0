From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasper-gtk-theme: reinit at 0-unstable-2025-04-02
Date: Wed, 30 Sep 2026 12:29:08 +0000
Message-ID: <568457.rc4144556983@nixpkgs.nixlore.dev>
In-Reply-To: <568457.patch.fd28d09ee681@nixpkgs.nixlore.dev>
References: <568457@nixpkgs.nixlore.dev> <568457.patch.fd28d09ee681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568457#discussion_r4144556983
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jasper-gtk-theme/package.nix b/pkgs/by-name/ja/jasper-gtk-theme/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ]
> +  tweaks
> +
> +  stdenvNoCC.mkDerivation
> +  {
> +    inherit pname;
> +    version = "0-unstable-2025-04-02";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
