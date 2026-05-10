From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add option to prune all volumes when auto pruning
Date: Sun, 10 May 2026 11:45:37 +0000
Message-ID: <508604.rc3214791728@nixpkgs.nixlore.dev>
In-Reply-To: <508604.patch.88782420cda6@nixpkgs.nixlore.dev>
References: <508604@nixpkgs.nixlore.dev> <508604.patch.88782420cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508604#discussion_r3214791728
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -157,6 +157,14 @@ in
>            Whether to periodically prune Docker resources. If enabled, a
>            systemd timer will run `docker system prune -f`
>            as specified by the `dates` option.
> +
> +          NOTE: by default this does not prune volumes. Anonymous volumes
> +          can be pruned by passing "--volumes" to [autoPrune.flags](#opt-virtualisation.docker.autoPrune.flags).
> +
> +          To prune all volumes (not just anonymous ones) `autoPrune.allVolumes.enable` [autoPrune.allVolumes.enable](#opt-virtualisation.docker.autoPrune.allVolumes.enable)

```suggestion
          To prune all volumes (not just anonymous ones) [`autoPrune.allVolumes.enable`](#opt-virtualisation.docker.autoPrune.allVolumes.enable)
```
