From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Sun, 07 Dec 2025 09:26:00 +0000
Message-ID: <468353.rc2596185371@nixpkgs.nixlore.dev>
In-Reply-To: <468353.patch.411d7ebdda42@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev> <468353.patch.411d7ebdda42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#discussion_r2596185371
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  python3,
> +  sqlite,
> +  vala,
> +  libwebsockets,
> +  fuse,
> +}:
> +
> +stdenv.mkDerivation rec {

`finalAttrs` pattern is preferable to `rec`. See: https://github.com/NixOS/nixpkgs/issues/293452

Also for seafile-gui
