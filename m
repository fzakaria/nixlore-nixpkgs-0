From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow to pass extra initrd archives to the bootloader
Date: Wed, 24 Jun 2026 14:34:58 +0000
Message-ID: <534265.rc3467915854@nixpkgs.nixlore.dev>
In-Reply-To: <534265.r4563156110@nixpkgs.nixlore.dev>
References: <534265@nixpkgs.nixlore.dev> <534265.r4563156110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534265#discussion_r3467915854
X-GitHub-Login: flokli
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

Do we want to temporarily disable this until https://github.com/Limine-Bootloader/Limine/pull/599 ends up in a release and trickled into nixpkgs?
