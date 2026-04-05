From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvheadend: re-add package and NixOS module
Date: Sun, 05 Apr 2026 17:02:19 +0000
Message-ID: <495752.rc3037100518@nixpkgs.nixlore.dev>
In-Reply-To: <495752.patch.eba34aca09bd@nixpkgs.nixlore.dev>
References: <495752@nixpkgs.nixlore.dev> <495752.patch.eba34aca09bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495752#discussion_r3037100518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tvheadend.nix b/nixos/modules/services/networking/tvheadend.nix
> @@ -0,0 +1,161 @@
> [...]
> +      type = lib.types.port;
> +      default = 9982;
> +      description = "Port to bind HTSP to.";
> +    };
> +
> +    ipv6 = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;

```suggestion
      default = true;
```
