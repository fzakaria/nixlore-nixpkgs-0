From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deye-dummycloud: init at c36009e
Date: Wed, 05 Nov 2025 14:13:12 +0000
Message-ID: <458603.rc2494692785@nixpkgs.nixlore.dev>
In-Reply-To: <458603.patch.8cf0821001c0@nixpkgs.nixlore.dev>
References: <458603@nixpkgs.nixlore.dev> <458603.patch.8cf0821001c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458603#discussion_r2494692785
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/deye-dummycloud.nix b/nixos/modules/services/home-automation/deye-dummycloud.nix
> @@ -0,0 +1,58 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.deye-dummycloud;
> +in
> +{
> +  options.services.deye-dummycloud = {
> +    enable = mkEnableOption "Enable the deye-dummycloud service";

the final description is generated as `Whether to enable Enable the deye-dummycloud service.`
```suggestion
    enable = mkEnableOption "the deye-dummycloud service";
```
