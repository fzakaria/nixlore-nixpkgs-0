From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 09:10:39 +0000
Message-ID: <531744.rc3412301223@nixpkgs.nixlore.dev>
In-Reply-To: <531744.rc3411582596@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.rc3411582596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3412301223
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      "aarch64-linux"
> +      "aarch64-windows"
> +      "i686-linux"
> +      "i686-windows"
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +      "x86_64-windows"
> +    ];

The comment is mostly just a note for myself. I want to try to get it running on an ESP32, so I will need to do the patching, but I don’t want that getting in the way of an “init” (as I don’t even have the hardware yet to test).
