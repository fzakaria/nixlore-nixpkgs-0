From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprisence: init at 1.2.4
Date: Mon, 11 Aug 2025 15:23:24 +0000
Message-ID: <432838.rc2267120110@nixpkgs.nixlore.dev>
In-Reply-To: <432838.rc2267097480@nixpkgs.nixlore.dev>
References: <432838@nixpkgs.nixlore.dev> <432838.rc2267097480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432838#discussion_r2267120110
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  dbus,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Seems it does, will push in a sec.
