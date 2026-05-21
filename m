From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMF{,-{cloud-hypervisor,xen}}: minor improvements
Date: Thu, 21 May 2026 16:29:04 +0000
Message-ID: <522690.rc3282757503@nixpkgs.nixlore.dev>
In-Reply-To: <522690.rc3282728981@nixpkgs.nixlore.dev>
References: <522690@nixpkgs.nixlore.dev> <522690.rc3282728981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522690#discussion_r3282757503
X-GitHub-Login: SigmaSquadron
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

I think it's best we work on the refactor instead of duplicating efforts here.
