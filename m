From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 23 Jul 2026 08:10:18 +0000
Message-ID: <544393.rc3636543658@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3636543658
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +{
> +  options.services.moonshine = {
> +    enable = lib.mkEnableOption "Moonshine, a headless game streaming server for Moonlight clients";
> +
> +    package = lib.mkPackageOption pkgs "moonshine" { };
> +
> +    user = lib.mkOption {
> +      type = lib.types.str;

```suggestion
      type = lib.types.nonEmptyStr;
```
