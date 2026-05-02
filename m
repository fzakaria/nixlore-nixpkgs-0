From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sat, 02 May 2026 17:44:05 +0000
Message-ID: <510425.rc3176994395@nixpkgs.nixlore.dev>
In-Reply-To: <510425.rc3176091870@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.rc3176091870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176994395
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      lib.makeLibraryPath [
> +        libGL
> +        vulkan-loader
> +        wayland
> +      ]
> +    }" $out/bin/pandora_launcher
> +  '';
> +

Rebuilding with all of your suggestions, hold on a sec 😅 Thanks for the review.

Might make a PR to upstream (trivial since they use clap, but currently they don't even track versions in `Cargo.toml`, just in git tags...)
