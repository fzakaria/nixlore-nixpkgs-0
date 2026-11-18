From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: document roles-vs-enabled distinction and config ephemerality
Date: Wed, 18 Nov 2026 22:20:17 +0000
Message-ID: <541301.rc4621651287@nixpkgs.nixlore.dev>
In-Reply-To: <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
References: <541301@nixpkgs.nixlore.dev> <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541301#discussion_r4621651287
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -272,6 +275,15 @@ in
>        description = ''
>          Frigate configuration as a nix attribute set.
>  
> +        The configuration file served to Frigate is generated from this
> +        option and copied into {file}`/run/frigate/frigate.yml` each time
> +        `frigate.service` starts.

```suggestion
        The configuration file served to Frigate is generated from this
        option and copied to {file}`/run/frigate/frigate.yml` every time
        `frigate.service` starts.
```
