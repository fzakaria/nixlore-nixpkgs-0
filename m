From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 14:42:00 +0000
Message-ID: <527964.rc3356808674@nixpkgs.nixlore.dev>
In-Reply-To: <527964.rc3356729034@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev> <527964.rc3356729034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#discussion_r3356808674
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rns/package.nix b/pkgs/by-name/rn/rns/package.nix
> @@ -1 +1,20 @@
> [...]
> +        rns
> +        lxmf
> +      ]
> +    ))
> +  ];
> +
> +  pathsToLink = [
> +    "/bin"

Yes, I just tested and yes, you're right. Dang. I don't really know how to fix this gracefully. Do you have a better alternative in mind ?
