From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecosmic: init at 0.1-unstable-2026-01-21
Date: Mon, 23 Feb 2026 05:11:59 +0000
Message-ID: <493054.rc2839105054@nixpkgs.nixlore.dev>
In-Reply-To: <493054.patch.cf5a0ed45c32@nixpkgs.nixlore.dev>
References: <493054@nixpkgs.nixlore.dev> <493054.patch.cf5a0ed45c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493054#discussion_r2839105054
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  qt6,
> +  ripgrep,
> +  rustPlatform,
> +  rustc,
> +  writeShellScript,
> +}:
> +
> +stdenv.mkDerivation (self: {

I'm 99% sure `finalAttrs` is the preferred naming scheme here


```suggestion
stdenv.mkDerivation (finalAttrs: {
```
