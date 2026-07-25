From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sat, 25 Jul 2026 11:58:04 +0000
Message-ID: <535595.rc3650129827@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3650129827
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +in
> +{
> +  options.services.gitlab.registry = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Enable GitLab container registry.";
> +    };

This is pretty commonly shortened:

```suggestion
    enable = lib.mkEnableOption "GitLab container registry";
```
