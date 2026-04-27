From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Mon, 27 Apr 2026 12:19:23 +0000
Message-ID: <512018.rc3147212016@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3143876031@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3143876031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3147212016
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py
> @@ -0,0 +1,472 @@
> [...]
> +
> +
> +#: Registry of CLI names to constructors; extended by later commits.
> +ELEVATORS: Final[dict[str, type[Elevator]]] = {
> +    "none": NoElevator,
> +    "sudo": SudoElevator,
> +    "run0": Run0Elevator,
> +}

done
