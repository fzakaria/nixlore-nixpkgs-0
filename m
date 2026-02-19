From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/voxinput: init at 1.0.0
Date: Thu, 19 Feb 2026 02:18:51 +0000
Message-ID: <475019.rc2825364795@nixpkgs.nixlore.dev>
In-Reply-To: <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev> <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019#discussion_r2825364795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/voxinput.nix b/nixos/modules/services/accessibility/voxinput.nix
> @@ -0,0 +1,74 @@
> [...]
> +    enable = lib.mkEnableOption "VoxInput speech-to-text daemon";
> +
> +    package = lib.mkPackageOption pkgs "voxinput" { };
> +
> +    environment = lib.mkOption {
> +      default = { };
> +      type = lib.types.attrsOf lib.types.str;
> +      # When updating the documentation see also https://github.com/richiejp/VoxInput/blob/v{pkgs.version}/main.go

```suggestion
      # When updating the documentation see also https://github.com/richiejp/VoxInput/blob/main/main.go
```
