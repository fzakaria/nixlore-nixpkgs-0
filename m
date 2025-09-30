From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Tue, 30 Sep 2025 09:48:08 +0000
Message-ID: <445583.rc2390619041@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2390362178@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2390362178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2390619041
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +assert lib.assertOneOf "displayServer" displayServer [
> +  "x11"
> +  "wayland"
> +];
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ringboard";

Good catch!
