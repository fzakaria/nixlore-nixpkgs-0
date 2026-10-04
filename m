From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] metube: init at 2026.04.09
Date: Sun, 04 Oct 2026 12:37:45 +0000
Message-ID: <508774.rc4177614459@nixpkgs.nixlore.dev>
In-Reply-To: <508774.patch.5219d337a133@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev> <508774.patch.5219d337a133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774#discussion_r4177614459
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/metube.nix b/nixos/modules/services/web-apps/metube.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +      group = lib.mkOption {
> +        type = lib.types.str;
> +        default = "metube";
> +        description = "Group with will own the downloaded files";
> +      };
> +
> +      openPorts = lib.mkOption {

Any reason you don't call this `openFirewall`? It's way more common:
https://search.nixos.org/options?channel=26.05&query=openports&type=options
https://search.nixos.org/options?channel=26.05&query=openfirewall&type=options

Other than that, LGTM. Will test this in a bit.
