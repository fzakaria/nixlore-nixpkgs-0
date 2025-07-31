From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Thu, 31 Jul 2025 22:48:28 +0000
Message-ID: <428153.rc2246527398@nixpkgs.nixlore.dev>
In-Reply-To: <428153.rc2246355996@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev> <428153.rc2246355996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#discussion_r2246527398
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -58,6 +58,35 @@ let
> [...]
> +    };
> +
> +  appendSettings =
> +    hostName:
> +    pkgs.writeTextFile {
> +      name = "append-drupal-settings-${hostName}";
> +      text = ''
> +

It's getting appended to the end of a file that already has one.
