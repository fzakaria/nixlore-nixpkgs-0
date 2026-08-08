From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sat, 08 Aug 2026 20:09:14 +0000
Message-ID: <443747.rc3741515998@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3741515998
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  meta = {
> +    description = "Modern full-featured (and hopefully) secure gopher daemon";
> +    homepage = "https://gophernicus.org/";
> +    changelog = "https://github.com/gophernicus/gophernicus/blob/${finalAttrs.src.tag}/changelog";
> +    license = lib.licenses.bsd2;
> +    platforms = lib.platforms.unix;
> +    broken = stdenv.hostPlatform.isDarwin;

Tt's completely understandable if you cannot/do not want to support `aarch64-darwin`, but I would only mark it as broken if you actually have a report that it doesn't work—it works fine for me.
