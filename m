From: "Joey574" <Joey574@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciipat: init at 1.7.0
Date: Mon, 26 Oct 2026 19:41:38 +0000
Message-ID: <578155.rc4381678145@nixpkgs.nixlore.dev>
In-Reply-To: <578155.rc4366519172@nixpkgs.nixlore.dev>
References: <578155@nixpkgs.nixlore.dev> <578155.rc4366519172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578155#discussion_r4381678145
X-GitHub-Login: Joey574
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

readded ```strictDeps``` and ```__structuredAttrs```.
