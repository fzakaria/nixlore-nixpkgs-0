From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Fri, 09 Oct 2026 16:24:34 +0000
Message-ID: <485667.rc4232269104@nixpkgs.nixlore.dev>
In-Reply-To: <485667.rc4177013163@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.rc4177013163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4232269104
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

Got it, thanks.
