From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Mon, 10 Aug 2026 08:08:17 +0000
Message-ID: <443747.rc3747702891@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc3741515998@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc3741515998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3747702891
X-GitHub-Login: h7x4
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

I only marked it as such, because I have no hardware to verify :sweat_smile:

I'll take your word for it.
