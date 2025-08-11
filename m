From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprisence: init at 1.2.4
Date: Mon, 11 Aug 2025 15:16:42 +0000
Message-ID: <432838.rc2267100492@nixpkgs.nixlore.dev>
In-Reply-To: <432838.patch.0c08b21a7484@nixpkgs.nixlore.dev>
References: <432838@nixpkgs.nixlore.dev> <432838.patch.0c08b21a7484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432838#discussion_r2267100492
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    dbus
> +    openssl
> +  ];
> +
> +  meta = with lib; {

Not sure if necessary but I think you could add that it is being built from source, and not a binary repackage
