From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedoom: init at 0.13.0
Date: Mon, 02 Mar 2026 23:26:34 +0000
Message-ID: <494611.rc2875216417@nixpkgs.nixlore.dev>
In-Reply-To: <494611.rc2874634557@nixpkgs.nixlore.dev>
References: <494611@nixpkgs.nixlore.dev> <494611.rc2874634557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494611#discussion_r2875216417
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedoom/package.nix b/pkgs/by-name/fr/freedoom/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "prefix="
> +    "bindir=/bin"
> +    "waddir=/share/games/doom"
> +    "docdir=/share/doc/${finalAttrs.pname}"

What if the user wants to override `pname`, how would we avoid name collision?
