From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-chrome: system-wide module
Date: Mon, 23 Feb 2026 20:23:24 +0000
Message-ID: <493396.rc2842904687@nixpkgs.nixlore.dev>
In-Reply-To: <493396.patch.1a06314fe1dd@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev> <493396.patch.1a06314fe1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396#discussion_r2842904687
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
> @@ -0,0 +1,62 @@
> [...]
> +    policies = lib.mkOption {
> +      type = lib.types.attrs;
> +      default = { };
> +      example = {
> +        HomepageLocation = "https://nixos.org";
> +        PasswordManagerEnabled = false;
> +      };
> +      description = "Chrome enterprise policies written to managed policies JSON.";

Maybe we could list a man page or help page regarding how these policies should be written?
