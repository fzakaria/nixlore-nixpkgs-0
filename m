From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-chrome: system-wide module
Date: Mon, 23 Feb 2026 20:28:54 +0000
Message-ID: <493396.rc2842929528@nixpkgs.nixlore.dev>
In-Reply-To: <493396.patch.1a06314fe1dd@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev> <493396.patch.1a06314fe1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396#discussion_r2842929528
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    commandLineArgs = lib.mkOption {
> +      type = lib.types.str;
> +      default = "";
> +      example = "--disable-gpu --enable-features=VaapiVideoDecoder";
> +      description = ''
> +        Extra command line arguments passed to Google Chrome.
> +      '';

nit: You use `"..."` for most of the descriptions except this one. Any reason for the inconsistency?
