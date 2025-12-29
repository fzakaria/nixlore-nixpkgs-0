From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyhaj: init at version 0.2.0
Date: Mon, 29 Dec 2025 19:29:34 +0000
Message-ID: <474820.rc2651625477@nixpkgs.nixlore.dev>
In-Reply-To: <474820@nixpkgs.nixlore.dev>
References: <474820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474820#discussion_r2651625477
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui-rs/package.nix b/pkgs/by-name/je/jellyfin-tui-rs/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  mpv-unwrapped,
> +  sqlite,
> +  versionCheckHook,
> +  mpris ? stdenv.isLinux,

I think consistency-wise the naming here should be `useMpris` or `withMpris`.
