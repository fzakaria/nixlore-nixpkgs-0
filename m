From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 10.0.0 -> 10.0.2
Date: Thu, 09 Jul 2026 00:20:00 +0000
Message-ID: <528118.rc3548037535@nixpkgs.nixlore.dev>
In-Reply-To: <528118.rc3544925532@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev> <528118.rc3544925532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118#discussion_r3548037535
X-GitHub-Login: ccicnce113424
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

libseat support is always enabled during build.
