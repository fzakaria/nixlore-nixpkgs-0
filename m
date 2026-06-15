From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 10:24:10 +0000
Message-ID: <531744.rc3412728713@nixpkgs.nixlore.dev>
In-Reply-To: <531744.rc3412373567@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.rc3412373567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3412728713
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    "bin/mirth2"
> +    "bin/mirth3"
> +  ];
> +
> +  doCheck = true;
> +
> +  # The raw binary @ $bin will need wrapping to get the stdlib @ $lib, but this
> +  # allows more flexiblity to build one’s own wrapper with a different stdlib.

not a bad idea
