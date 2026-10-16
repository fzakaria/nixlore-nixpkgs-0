From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Fri, 16 Oct 2026 14:48:59 +0000
Message-ID: <572133.rc4295932421@nixpkgs.nixlore.dev>
In-Reply-To: <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev> <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#discussion_r4295932421
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microkit-sdk/package.nix b/pkgs/by-name/mi/microkit-sdk/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +      mkdir -p "$out/lib/rustlib/src/rust"
> +      ln -s ${rustPlatform.rustLibSrc} "$out/lib/rustlib/src/rust/library"
> +    '';
> +  };
> +
> +  python = python312.withPackages (
> +    ps: with ps; [
> +      ply

Nitpick, but I'm a fan of ordering the packages in a list alphanumerically.
