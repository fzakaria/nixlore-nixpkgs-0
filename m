From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-meet{,-frontend}: 0.14.0 -> 0.15.0; lasuite-meet: refactor; nixos/lasuite-meet: refactor; nixos/lasuite-meet: add addons settings
Date: Wed, 20 May 2026 11:24:40 +0000
Message-ID: <517396.rc3273497179@nixpkgs.nixlore.dev>
In-Reply-To: <517396.patch.06ddcdd6dc38@nixpkgs.nixlore.dev>
References: <517396@nixpkgs.nixlore.dev> <517396.patch.06ddcdd6dc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517396#discussion_r3273497179
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
> @@ -77,12 +81,37 @@ let
> [...]
> +      [ "services" "lasuite-meet" "backendPackage" ]
> +      [ "services" "lasuite-meet" "package" ]
> +    )
> +    (mkRemovedOptionModule [
> +      "services"
> +      "lasuite-meet"
> +      "frontendPackage"
> +    ] "services.lasuite-mette.package.frotend should be used instead")

```suggestion
    ] "services.lasuite-mette.package.frontend should be used instead")
```
