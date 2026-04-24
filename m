From: "daimond113" <daimond113@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pesde: init at 0.7.3
Date: Fri, 24 Apr 2026 14:09:58 +0000
Message-ID: <512280.rc3138242560@nixpkgs.nixlore.dev>
In-Reply-To: <512280.patch.1021584703a5@nixpkgs.nixlore.dev>
References: <512280@nixpkgs.nixlore.dev> <512280.patch.1021584703a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512280#discussion_r3138242560
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  cargoHash = "sha256-1k7bmH4ocF9JK15C7YonCmwDKVh639Nropuzm62roDA=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    openssl
> +    dbus
> +    sqlite

Is `sqlite` needed? I'm not aware of it being a dependency and it seems to build without it.
