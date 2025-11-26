From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: move to pkgs/by-name & refactor a bit
Date: Wed, 26 Nov 2025 15:01:12 +0000
Message-ID: <464332.rc2565349545@nixpkgs.nixlore.dev>
In-Reply-To: <464332.rc2554428462@nixpkgs.nixlore.dev>
References: <464332@nixpkgs.nixlore.dev> <464332.rc2554428462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464332#discussion_r2565349545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12348,16 +12348,19 @@ with pkgs;
> [...]
> -      timeshift = callPackage ../applications/backup/timeshift { grubPackage = grub2; };
> -      timeshift-minimal = callPackage ../applications/backup/timeshift/minimal.nix { };
> -    })
> -    timeshift-unwrapped
> -    timeshift
> -    timeshift-minimal
> -    ;
> +  timeshift-minimal = callPackage ../by-name/ti/timeshift/package.nix { };

> timeshift and timeshift-unwrapped?

I think that's a good name :)
