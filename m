From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nih-plug: init at 0-unstable-2026-05-10
Date: Sat, 16 May 2026 12:19:07 +0000
Message-ID: <520231.rc3252787537@nixpkgs.nixlore.dev>
In-Reply-To: <520231.patch.ef4ebc2ac90a@nixpkgs.nixlore.dev>
References: <520231@nixpkgs.nixlore.dev> <520231.patch.ef4ebc2ac90a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520231#discussion_r3252787537
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nih-plug/package.nix b/pkgs/by-name/ni/nih-plug/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +  libxcb,
> +  libxcb-wm,
> +  python3,
> +}:
> +
> +# NIH-plug is split into two things:
> +#
> +#   * a Rust audio-plugin framework (the `nih_plug*` library crates), and

Note that the upstream states the framework is in maintenance mode.
