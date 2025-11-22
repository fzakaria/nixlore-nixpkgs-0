From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Sat, 22 Nov 2025 08:41:08 +0000
Message-ID: <462287.rc2552619231@nixpkgs.nixlore.dev>
In-Reply-To: <462287.rc2551211943@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.rc2551211943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2552619231
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,232 @@
> [...]
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Whether to open the port in the firewall.
> +      '';
> +    };

It  was like this initialy, but @pluiedev suggested a better message in https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120830912 and I didn't like that "hacky syntax" and suggested to make it a normal option in https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2462977699.
