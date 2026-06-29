From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Mon, 29 Jun 2026 16:08:04 +0000
Message-ID: <535595.rc3493096236@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3493096236
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +      '';
> +    };
> +
> +    storagePath = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      default =
> +        if lib.versionAtLeast config.system.stateVersion "27.05" then
> +          "/var/lib/gitlab-conntainer-registry"

```suggestion
          "/var/lib/gitlab-container-registry"
```
