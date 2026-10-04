From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Sun, 04 Oct 2026 10:01:59 +0000
Message-ID: <485667.rc4177038982@nixpkgs.nixlore.dev>
In-Reply-To: <485667.rc4177013163@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.rc4177013163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4177038982
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/tytanic/package.nix b/pkgs/by-name/ty/tytanic/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      mit
> +    ];
> +    mainProgram = "tt";
> +    maintainers = with lib.maintainers; [
> +      andrew15-5
> +      tingerrr
> +    ];
> +    platforms = lib.platforms.all; # Should work on most platforms.

It looks like it does something similar, but I'm not sure about the order of operations without looking into each function/argument.

https://github.com/NixOS/nixpkgs/blob/18ad9e369249806b855534dba33a5ee4ee277d1c/pkgs/build-support/rust/build-rust-package/default.nix?plain=1#L178-L182
