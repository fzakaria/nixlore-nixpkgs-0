From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 05:38:43 +0000
Message-ID: <470575.rc2702129697@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3675238873@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3675238873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702129697
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,619 @@
> [...]
> +  );
> +
> +  appsSubmoduleType = types.listOf (
> +    types.submodule {
> +      options = {
> +        flag = mkOption {
> +          type = types.str;
> +          description = "The flag or argument name";

```suggestion
          description = "The flag or argument name.";
```
Nitpick, but unlike `meta.description` these should be full sentences. Same with all the other descriptions.
