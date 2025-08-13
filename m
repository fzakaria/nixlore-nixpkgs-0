From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Wed, 13 Aug 2025 11:57:44 +0000
Message-ID: <433364.rc2273172857@nixpkgs.nixlore.dev>
In-Reply-To: <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2273172857
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    '';
> +    homepage = "https://collectl.sourceforge.net/";
> +    downloadPage = "https://sourceforge.net/projects/collectl/files/";
> +    license = with licenses; [
> +      artistic1
> +      gpl1Plus
> +    ];
> +    maintainers = with maintainers; [ ];

A new package cannot be immediately orphaned. Please [sign up as a maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer) and assign yourself to this package. You are expected to be able to maintain (update in a reasonable timeframe and periodically check [hydra.nixos.org](https://hydra.nixos.org) to see if the package still builds) for at least one NixOS release cycle, which takes around 7 months.
