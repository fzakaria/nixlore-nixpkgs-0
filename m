From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-beta.11 -> 1.0.0-beta.14
Date: Sun, 14 Jun 2026 16:12:29 +0000
Message-ID: <531569.rc3409841590@nixpkgs.nixlore.dev>
In-Reply-To: <531569.patch.b4cf3a59449a@nixpkgs.nixlore.dev>
References: <531569@nixpkgs.nixlore.dev> <531569.patch.b4cf3a59449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531569#discussion_r3409841590
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pijul/package.nix b/pkgs/by-name/pi/pijul/package.nix
> @@ -15,16 +15,14 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-IhArTiReUdj49bA+XseQpOiszK801xX5LdLj8vXD8rs=";
> -
> -  patches = [ ./fix-rand-0.9-sanakirja-imports.patch ];
> +  cargoHash = "sha256-yPzDzfD+QdhAXdyvzDV1z9HDe1mwF9cRCsliejr8H88=";
>  
>    doCheck = false;

Why not? Are there no tests?

Probably worth adding a comment either way.
