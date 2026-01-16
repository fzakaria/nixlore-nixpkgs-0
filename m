From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drasl: init at 3.4.2
Date: Fri, 16 Jan 2026 17:10:07 +0000
Message-ID: <480696.rc2699309294@nixpkgs.nixlore.dev>
In-Reply-To: <480696.patch.465d889bc1f8@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev> <480696.patch.465d889bc1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696#discussion_r2699309294
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drasl.nix b/nixos/modules/services/web-apps/drasl.nix
> @@ -0,0 +1,140 @@
> [...]
> +    package = lib.mkPackageOption inputs.self.packages.${pkgs.stdenv.hostPlatform.system} "drasl" { };
> +    enableDebug = lib.mkEnableOption "debugging";
> +    settings = lib.mkOption {
> +      type = format.type;
> +      default = { };
> +      description = ''
> +        Configuration for Drasl. See the
> +        [Drasl documentation](https://github.com/unmojang/drasl/blob/master/doc/configuration.md)

Should probably replace these with https://github.com/unmojang/drasl/blob/v${package.version}/doc/configuration.md.
