From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-chrome: system-wide module
Date: Sun, 19 Apr 2026 10:17:40 +0000
Message-ID: <493396.rc3106669328@nixpkgs.nixlore.dev>
In-Reply-To: <493396.rc2842888664@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev> <493396.rc2842888664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396#discussion_r3106669328
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
> @@ -0,0 +1,62 @@
> [...]
> +        "cjpalhdlnbpafiamejdnhcphjbkeiagm" # uBlock Origin
> +        "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
> +      ];
> +      description = "List of Chrome extension IDs to force install.";
> +    };
> +
> +    commandLineArgs = lib.mkOption {
> +      type = lib.types.str;

That's a good catch. I'll PR this change soon when I find a way to append command line args into the final package.
