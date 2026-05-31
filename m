From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Sun, 31 May 2026 09:02:18 +0000
Message-ID: <525227.rc3329965135@nixpkgs.nixlore.dev>
In-Reply-To: <525227.rc3318926877@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.rc3318926877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3329965135
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  lua5_3,
> +  libx11,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "meandmyshadow";
> +  version = "0-unstable-2024-12-12";

also update the commit and PR titles
