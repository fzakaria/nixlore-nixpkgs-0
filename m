From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Sun, 27 Sep 2026 14:35:16 +0000
Message-ID: <549682.rc4115722062@nixpkgs.nixlore.dev>
In-Reply-To: <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4115722062
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,285 @@
> [...]
> +    enable = mkEnableOption "Grimmory, a self-hosted digital library for people who take their reading seriously.";
> +
> +    package = mkOption {
> +      description = "Grimmory package to use";
> +      default = pkgs.grimmory;
> +      defaultText = "pkgs.grimmory";
> +      type = types.package;
> +    };

I think `mkPackageOption` is simpler here.
