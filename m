From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gpgsmartcards: some tlc and adoption
Date: Sat, 30 May 2026 00:57:00 +0000
Message-ID: <525479.rc3327691869@nixpkgs.nixlore.dev>
In-Reply-To: <525479.rc3327530704@nixpkgs.nixlore.dev>
References: <525479@nixpkgs.nixlore.dev> <525479.rc3327530704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525479#discussion_r3327691869
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scdaemon-udev-rules-debian/package.nix b/pkgs/by-name/sc/scdaemon-udev-rules-debian/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    domain = "salsa.debian.org";
> +    owner = "debian";
> +    repo = "gnupg2";
> +    rev = "36b6978e8858ad72d0d61b59a936fd389dbee226";
> +    hash = "sha256-IgRPYRzIN3FGpuNWSy7zfF6tyj0rPq0CWAX31+i5bZY=";
> +  };

The other option is to pin it to gnupg stable version bumps. I think I prefer that idea. What do you think?

EDIT: Implemented this idea
