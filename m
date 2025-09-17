From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 20:41:22 +0000
Message-ID: <433154.rc2356736973@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356736973
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/README.md b/pkgs/by-name/ni/nixos-init/README.md
> @@ -0,0 +1,67 @@
> [...]
> +
> +- We already have a native API that can be used to easily extend the system
> +  (`systemd.services`). This is in all ways superior to the stringified and
> +  sequential nature of `system.activationScripts`.
> +- For the remaining functionality, a fully fledged programming language makes
> +  writing correct software easier and should improve the quality of the NixOS
> +  boot code.
> +- Most things can be started much later than you would typically assume.

"you" is a bit peculiar here. Not everyone reading this will assume things.
Maybe:
```suggestion
- Most things can be started much later than one might assume.
```
