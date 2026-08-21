From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:26:26 +0000
Message-ID: <550073.rc3831036832@nixpkgs.nixlore.dev>
In-Reply-To: <550073.rc3792751114@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.rc3792751114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3831036832
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
> @@ -0,0 +1,975 @@
> [...]
> +let
> +  # ToDo(maintenance): use erlang_28 or erlang_29 after
> +  # https://github.com/bonfire-networks/bonfire-app/issues/2110
> +  beamPkgs = beam.packages.erlang_27;
> +in
> +beamPkgs.mixRelease (
> +  let
> +    # ToDo(maintenance): use proper `finalAttrs` once `mixRelease` supports it.

This is merged, so should be reflected here.
