From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Thu, 08 Oct 2026 03:35:56 +0000
Message-ID: <549682.rc4214316481@nixpkgs.nixlore.dev>
In-Reply-To: <549682.rc4115722062@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.rc4115722062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4214316481
X-GitHub-Login: kraftnix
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

agreed, changed.
