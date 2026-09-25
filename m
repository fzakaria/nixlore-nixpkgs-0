From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 10:41:15 +0000
Message-ID: <566754.rc4103735298@nixpkgs.nixlore.dev>
In-Reply-To: <566754.patch.7f5817830171@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.patch.7f5817830171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4103735298
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist.nix b/nixos/modules/services/web-apps/grist.nix
> @@ -0,0 +1,247 @@
> [...]
> +in
> +{
> +  options.services.grist = {
> +    enable = mkEnableOption "Grist";
> +
> +    package = mkPackageOption pkgs "grist-core" { };
> +
> +    enableEnterprise = mkEnableOption "Grist enterprise code.";

```suggestion
    enableEnterprise = mkEnableOption "Grist enterprise code";
```
