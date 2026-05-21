From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMF{,-{cloud-hypervisor,xen}}: minor improvements
Date: Thu, 21 May 2026 16:24:27 +0000
Message-ID: <522690.rc3282728981@nixpkgs.nixlore.dev>
In-Reply-To: <522690.patch.0ff6f9616a3d@nixpkgs.nixlore.dev>
References: <522690@nixpkgs.nixlore.dev> <522690.patch.0ff6f9616a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522690#discussion_r3282728981
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -56,11 +58,22 @@
> [...]
> +    [
> +      adamcstephens
> +      mjoerg
> +      raitobezarius
> +      sigmasquadron
> +    ]
> +  ),
> +  metaTeams ? [ ],

Could we move this to a single `meta` similar to what I did in #522698?
