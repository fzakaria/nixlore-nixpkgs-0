From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Mon, 21 Jul 2025 04:02:13 +0000
Message-ID: <426875.rc2218141001@nixpkgs.nixlore.dev>
In-Reply-To: <426875.r3036398967@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.r3036398967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2218141001
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +        Name of the machine when registering it at the central or local api.
> +      '';
> +      default = config.networking.hostName;
> +      defaultText = lib.literalExpression "config.networking.hostName";
> +    };
> +
> +    localConfig = mkOption {
> +      type = types.submodule {

```suggestion
    localConfig = lib.mkOption {
      type = lib.types.submodule {
```
