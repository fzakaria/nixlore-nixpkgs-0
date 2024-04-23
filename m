From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Tue, 23 Apr 2024 09:32:04 +0000
Message-ID: <306159.rc1575949809@nixpkgs.nixlore.dev>
In-Reply-To: <306159.patch.9e58d98b5e8b@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.patch.9e58d98b5e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1575949809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/swhkd.nix b/nixos/modules/services/wayland/swhkd.nix
> @@ -0,0 +1,28 @@
> [...]
> +    package = mkPackageOption pkgs "swhkd" {};
> +    installManpages = mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = "install swhkd manual pages";
> +    };
> +    swhkdrc = mkOption {
> +      type = lib.types.str;

```suggestion
      type = lib.types.lines;
```
we probably want to merge that, don't we?
