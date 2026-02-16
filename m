From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-guppy: unstable-2023-10-04 -> 0.17.25, adopt
Date: Mon, 16 Feb 2026 09:48:50 +0000
Message-ID: <490738.rc2811540094@nixpkgs.nixlore.dev>
In-Reply-To: <490738.rc2810329730@nixpkgs.nixlore.dev>
References: <490738@nixpkgs.nixlore.dev> <490738.rc2810329730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490738#discussion_r2811540094
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-guppy/package.nix b/pkgs/by-name/ca/cargo-guppy/package.nix
> @@ -27,19 +28,23 @@ rustPlatform.buildRustPackage {
> [...]
>    ];
> +
>    cargoTestFlags = [
>      "-p"
>      "cargo-guppy"
>    ];
>  
> +  passthru.updateScript = nix-update-script { };

Yea, I should've probably tested it. I assumed it would take the prefix from the tag / rev field as it works with the v prefix too.
