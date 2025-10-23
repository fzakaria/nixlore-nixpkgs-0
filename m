From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 11:42:41 +0000
Message-ID: <454801.rc2454838428@nixpkgs.nixlore.dev>
In-Reply-To: <454801.patch.61d3a758fc7c@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.patch.61d3a758fc7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2454838428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nixbit.nix b/nixos/modules/programs/nixbit.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    repository = mkOption {
> +      type = types.str;
> +      default = "";
> +      description = "Git repository URL for Nixbit";
> +    };
> +
> +    forceAutostart = mkEnableOption "Force creation of autostart desktop entry when application starts";

```suggestion
    forceAutostart = mkEnableOption "" // {
      description = "Force creation of autostart desktop entry when application starts";
    };
```
