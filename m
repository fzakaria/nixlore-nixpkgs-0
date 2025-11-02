From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvrs: init at 0.1.9
Date: Sun, 02 Nov 2025 19:23:25 +0000
Message-ID: <452082.rc2484966094@nixpkgs.nixlore.dev>
In-Reply-To: <452082.rc2484965376@nixpkgs.nixlore.dev>
References: <452082@nixpkgs.nixlore.dev> <452082.rc2484965376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452082#discussion_r2484966094
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nvrs.nix b/nixos/modules/programs/nvrs.nix
> @@ -0,0 +1,47 @@
> [...]
> +  options.programs.nvrs = {
> +    enable = lib.mkEnableOption "nvrs";
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.nvrs;
> +      description = "The nvrs package to use.";
> +    };

npnp
