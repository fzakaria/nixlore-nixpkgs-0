From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/olm: init; nixos/{olm,newt,pangolin,gerbil}: add documentation chapters
Date: Sat, 26 Jul 2025 16:46:08 +0000
Message-ID: <428592.rc2233097525@nixpkgs.nixlore.dev>
In-Reply-To: <428592.patch.cd287989d11d@nixpkgs.nixlore.dev>
References: <428592@nixpkgs.nixlore.dev> <428592.patch.cd287989d11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428592#discussion_r2233097525
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.md b/nixos/modules/services/networking/newt.md
> @@ -0,0 +1,31 @@
> [...]
> +Those credentials can be found during site generation in the Pangolin dashboard. Once a site is created, these credentials are not shown again. After setting up the environment file, the following can be added to the NixOS configuration:
> +
> +```nix
> +{
> +  services.newt = {
> +    enable = true;
> +    environmentFile = "/var/lib/secrets/newt.env"
> +    # Since our environment file contains the NEWT_ID and PANGOLIN_ENDPOINT variables, both of the options below could be set to null.

```suggestion
    # Since our environment file contains the NEWT_ID and PANGOLIN_ENDPOINT variables, both of the options below could be omitted.
```
