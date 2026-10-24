From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciipat: init at 1.7.0
Date: Sat, 24 Oct 2026 21:23:07 +0000
Message-ID: <578155.rc4368567841@nixpkgs.nixlore.dev>
In-Reply-To: <578155.rc4366519172@nixpkgs.nixlore.dev>
References: <578155@nixpkgs.nixlore.dev> <578155.rc4366519172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578155#discussion_r4368567841
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciipat/package.nix b/pkgs/by-name/as/asciipat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [
> +    libx11
> +    libxi
> +    libpulseaudio
> +  ];
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

This is a mistake. `strictDeps` and `__structuredAttrs` need to be preserved.
