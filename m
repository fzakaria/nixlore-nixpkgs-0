From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow to pass extra initrd archives to the bootloader
Date: Thu, 25 Jun 2026 21:00:58 +0000
Message-ID: <534265.rc3477643319@nixpkgs.nixlore.dev>
In-Reply-To: <534265.rc3467915854@nixpkgs.nixlore.dev>
References: <534265@nixpkgs.nixlore.dev> <534265.rc3467915854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534265#discussion_r3477643319
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/multi-initrd.nix b/nixos/tests/multi-initrd.nix
> @@ -0,0 +1,96 @@
> [...]
> +        };
> +      };
> +
> +      inherit testScript;
> +    }
> +  );
> +
> +  limine = runTest ({

I just pulled the patch in using fetchpatch since it was merged upstream.
