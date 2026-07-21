From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Tue, 21 Jul 2026 13:44:17 +0000
Message-ID: <544033.rc3622656323@nixpkgs.nixlore.dev>
In-Reply-To: <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3622656323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
> @@ -12,14 +12,55 @@
> [...]
> +    maxima = false;
> +    octave = false;
> +    scilab = false;
> +    sage = false;
> +    lua = false;
> +    python = false;
> +    R = false;
> +  },

I think it would be easier if we would use withMaxima etc. as that makes it easier to discover when we remove things as things would not be silently ignored.
