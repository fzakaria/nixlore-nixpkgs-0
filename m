From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Mon, 16 Nov 2026 21:10:37 +0000
Message-ID: <445757.rc4591613953@nixpkgs.nixlore.dev>
In-Reply-To: <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev> <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757#discussion_r4591613953
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -58,6 +59,65 @@ in
>          Extra packages to add to PATH for the docker daemon process.
>        '';
>      };
> +
> +    autoPrune = {

small nit pick:

The `allVolumes` option is missing. "docker.nix" has `autoPrune.allVolumes.{enable,flags}`

I think this PR copies an older version of the "rootful" options.
