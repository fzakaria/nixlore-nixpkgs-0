From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 10.0.0 -> 10.0.2
Date: Wed, 08 Jul 2026 14:46:15 +0000
Message-ID: <528118.rc3544925532@nixpkgs.nixlore.dev>
In-Reply-To: <528118.patch.55e3dee99cae@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev> <528118.patch.55e3dee99cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118#discussion_r3544925532
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -20,25 +20,26 @@
> [...]
>    check,
>    bash,
> -  gawk,
>    inotify-tools,
>    buildPackages,
>    nix-update-script,
>    nixosTests,
> +  enableLibseat ? false,

Is there a way in Nixpkgs to ask hydra to build additional non-default variants, so that the NixOS option for this won't result in local build?

Do we mean to remove this option or change the default or make it no-op when the libseat feature is non-problematic?
