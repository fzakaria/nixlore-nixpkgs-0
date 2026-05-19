From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/suricata: add support for NFQUEUE packet capture mode
Date: Tue, 19 May 2026 20:38:00 +0000
Message-ID: <519957.rc3269471119@nixpkgs.nixlore.dev>
In-Reply-To: <519957.patch.0be008b7aa14@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev> <519957.patch.0be008b7aa14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957#discussion_r3269471119
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
> @@ -513,6 +513,69 @@ in
>        '';
>      };
>  
> +    # set defaults according to upstream suricata.yaml.in
> +    "nfq" = mkOption {
> +      type =
> +        with types;
> +        nullOr (submodule {

```suggestion
        types.nullOr (types.submodule {
```
