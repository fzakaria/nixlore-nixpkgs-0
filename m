From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomat: enable completion and install man pages
Date: Sun, 30 Nov 2025 07:45:32 +0000
Message-ID: <466400.rc2573492290@nixpkgs.nixlore.dev>
In-Reply-To: <466400.rc2573283049@nixpkgs.nixlore.dev>
References: <466400@nixpkgs.nixlore.dev> <466400.rc2573283049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466400#discussion_r2573492290
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomat/package.nix b/pkgs/by-name/to/tomat/package.nix
> @@ -34,6 +36,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      target/man/tomat-resume.1 \
> +      target/man/tomat-skip.1 \
> +      target/man/tomat-start.1 \
> +      target/man/tomat-status.1 \
> +      target/man/tomat-stop.1 \
> +      target/man/tomat-toggle.1 \
> +      target/man/tomat-watch.1 \
> +      target/man/tomat.1

Thanks, yes, that's a little bit more ergonomic :)
