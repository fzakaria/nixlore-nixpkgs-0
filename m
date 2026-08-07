From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinnacle: install shell completions
Date: Fri, 07 Aug 2026 03:28:00 +0000
Message-ID: <550078.rc3733236412@nixpkgs.nixlore.dev>
In-Reply-To: <550078.patch.99e5639bf715@nixpkgs.nixlore.dev>
References: <550078@nixpkgs.nixlore.dev> <550078.patch.99e5639bf715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550078#discussion_r3733236412
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
> @@ -121,6 +124,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      wayland
>      makeWrapper
>      autoPatchelfHook
> +    installShellFiles
> +    writableTmpDirAsHomeHook

pinnacle wants a log directory even for completion generation.
