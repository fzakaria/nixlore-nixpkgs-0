From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Sat, 07 Mar 2026 12:38:56 +0000
Message-ID: <497516.rc2899642756@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r2899642756
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,92 @@
> [...]
> +    '';
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.solaar;
> +      defaultText = "solaar";
> +      description = ''
> +        Package witch is used for Solaar

typo: witch -> which, though usually package selection in modules is done via `mkPackageOption`.

Also, as a general remark, descriptions in modules usually end with a period.
