From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: provision writable state and add NixOS service
Date: Thu, 24 Sep 2026 23:40:43 +0000
Message-ID: <566538.rc4099577303@nixpkgs.nixlore.dev>
In-Reply-To: <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
References: <566538@nixpkgs.nixlore.dev> <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566538#discussion_r4099577303
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openlinkhub.nix b/nixos/modules/services/hardware/openlinkhub.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.services.openlinkhub;
> +in
> +{
> +  options.services.openlinkhub = {
> +    enable = lib.mkEnableOption "OpenLinkHub device controller and WebUI";

nitpick (not blocking): just "OpenLinkHub" would do nicely

```suggestion
    enable = lib.mkEnableOption "OpenLinkHub";
```
