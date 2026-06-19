From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add RFC42 settings
Date: Fri, 19 Jun 2026 17:15:15 +0000
Message-ID: <532954.rc3443819693@nixpkgs.nixlore.dev>
In-Reply-To: <532954.patch.5e0c3907aa76@nixpkgs.nixlore.dev>
References: <532954@nixpkgs.nixlore.dev> <532954.patch.5e0c3907aa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532954#discussion_r3443819693
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -30,6 +32,21 @@ in
>  
>      package = mkPackageOption pkgs "polkit" { };
>  
> +    settings = mkOption {
> +      description = ''
> +        Options for polkitd.
> +        See {command}`man polkitd.conf`

We have an explicit formatting macro for referencing man pages
```suggestion
        See {manpage}`polkitd.conf(5)` man page for available options.
```

See e.g. [systemd.settings.Manager](https://search.nixos.org/options?channel=unstable&query=man+for+available+options#show=option%253Asystemd.settings.Manager) for how this looks on https://search.nixos.org.
