From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nih-plug: init at 0-unstable-2026-05-10
Date: Sat, 16 May 2026 12:27:43 +0000
Message-ID: <520231.rc3252796262@nixpkgs.nixlore.dev>
In-Reply-To: <520231.rc3252787537@nixpkgs.nixlore.dev>
References: <520231@nixpkgs.nixlore.dev> <520231.rc3252787537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520231#discussion_r3252796262
X-GitHub-Login: magnetophon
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

Yeah, I'm in the Rust Audio chat and they regularly discuss this topic.
There is a fork of the framework that is more active, but that's just the framework, not the plugins.
TBH: I think for audio plugins, it doesn;t really matter how old the software is; if it builds and works (and sounds good), it is good.
