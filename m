From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/olm: init; nixos/{olm,newt,pangolin,gerbil}: add documentation chapters
Date: Mon, 04 Aug 2025 23:39:07 +0000
Message-ID: <428592.rc2252796442@nixpkgs.nixlore.dev>
In-Reply-To: <428592.rc2251924823@nixpkgs.nixlore.dev>
References: <428592@nixpkgs.nixlore.dev> <428592.rc2251924823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428592#discussion_r2252796442
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin/clients.nix b/nixos/modules/services/networking/pangolin/clients.nix
> @@ -0,0 +1,232 @@
> [...]
> +        [
> +          "newt"
> +          "olm"
> +        ]
> +      )
> +      ++ [
> +        {
> +          assertion = cfg.newt.enable -> !cfg.olm.enable;

Wait, why is that wrong? I'm trying to check if both are enabled at the same time, and the normal implication works.
