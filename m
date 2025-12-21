From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mangowc: add module
Date: Sun, 21 Dec 2025 21:05:45 +0000
Message-ID: <473047.rc2638108101@nixpkgs.nixlore.dev>
In-Reply-To: <473047.patch.0f6411596efe@nixpkgs.nixlore.dev>
References: <473047@nixpkgs.nixlore.dev> <473047.patch.0f6411596efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473047#discussion_r2638108101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/mangowc.nix b/nixos/modules/programs/wayland/mangowc.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # Necessary Wayland plumbing
> +    xdg.portal = {
> +      enable = lib.mkDefault true;

```suggestion
      enable = true;
```
if it is necessary, it should not be off
