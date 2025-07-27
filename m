From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/local-content-share: init module
Date: Sun, 27 Jul 2025 18:42:59 +0000
Message-ID: <426887.rc2234094047@nixpkgs.nixlore.dev>
In-Reply-To: <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
References: <426887@nixpkgs.nixlore.dev> <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426887#discussion_r2234094047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/local-content-share.nix b/nixos/modules/services/misc/local-content-share.nix
> @@ -0,0 +1,54 @@
> [...]
> +{
> +  options.services.local-content-share = {
> +    enable = mkEnableOption "Local-Content-Share";
> +
> +    package = mkPackageOption pkgs "local-content-share" { };
> +
> +    port = mkOption {
> +      type = types.int;

```suggestion
      type = types.port;
```
