From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanidm_1_7: init at 1.7.1
Date: Wed, 06 Aug 2025 18:54:32 +0000
Message-ID: <430205.rc2258010714@nixpkgs.nixlore.dev>
In-Reply-To: <430205.rc2257973319@nixpkgs.nixlore.dev>
References: <430205@nixpkgs.nixlore.dev> <430205.rc2257973319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430205#discussion_r2258010714
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
> @@ -49,16 +64,13 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };

Yes, but I'll plan on addressing that on next bump to avoid another round of building things.
