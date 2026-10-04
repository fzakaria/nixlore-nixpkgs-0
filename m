From: "hunterwilkins2" <hunterwilkins2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] metube: init at 2026.04.09
Date: Sun, 04 Oct 2026 23:58:17 +0000
Message-ID: <508774.rc4179849736@nixpkgs.nixlore.dev>
In-Reply-To: <508774.rc4177614459@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev> <508774.rc4177614459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774#discussion_r4179849736
X-GitHub-Login: hunterwilkins2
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

renamed to `openFirewall`
