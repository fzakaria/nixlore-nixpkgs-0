From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: add enabledRules option
Date: Tue, 10 Nov 2026 22:34:41 +0000
Message-ID: <564826.rc4531417559@nixpkgs.nixlore.dev>
In-Reply-To: <564826.patch.81072e3d1039@nixpkgs.nixlore.dev>
References: <564826@nixpkgs.nixlore.dev> <564826.patch.81072e3d1039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564826#discussion_r4531417559
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -154,6 +154,15 @@ in
> [...]
>      };
>  
> +    enabledRules = mkOption {
> +      type = types.listOf types.str;
> +      default = [ ];
> +      description = ''
> +        List of rules that should be re-enabled despite being disabled via
> +        {option}`services.suricata.disabledRules`.

```suggestion
        [](#opt-services.suricata.disabledRules).
```

you can check that the link renders correctly by building the nixos manual yourself:

```
nix-build nixos/release.nix -A manual.x86_64-linux
```
