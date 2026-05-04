From: "SolidEva" <SolidEva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add option to prune all volumes when auto pruning
Date: Mon, 04 May 2026 16:00:58 +0000
Message-ID: <508604.rc3182815039@nixpkgs.nixlore.dev>
In-Reply-To: <508604.rc3086830980@nixpkgs.nixlore.dev>
References: <508604@nixpkgs.nixlore.dev> <508604.rc3086830980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508604#discussion_r3182815039
X-GitHub-Login: SolidEva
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
> +          can be pruned by passing "--volumes" to `autoPrune.flags`.

ah cool, thanks, added
