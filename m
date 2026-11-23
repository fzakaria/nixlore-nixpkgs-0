From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maplibre-native: init at 0-unstable-2026-07-13
Date: Mon, 23 Nov 2026 18:05:03 +0000
Message-ID: <590987.rc4669907560@nixpkgs.nixlore.dev>
In-Reply-To: <590987.rc4669767995@nixpkgs.nixlore.dev>
References: <590987@nixpkgs.nixlore.dev> <590987.rc4669767995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590987#discussion_r4669907560
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maplibre-native/package.nix b/pkgs/by-name/ma/maplibre-native/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "maplibre-native";
> +  version = "0-unstable-2026-07-13";
> +
> +  # This commit is the one that the maplibre_native Rust crate is written
> +  # against (its build.rs's MLN_COMMIT). It is unfortunately to not pin a
> +  # release, but since this is being adding for sake of martin (which we

I meant that it is unfortunate that I am not using one of their tags, and instead using a rando version.

I will reword this.
