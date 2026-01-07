From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-zsh-plugin: init at 1.0.0-unstable-2025-12-15
Date: Wed, 07 Jan 2026 16:06:58 +0000
Message-ID: <477783.rc2669068812@nixpkgs.nixlore.dev>
In-Reply-To: <477783.patch.9e2f7f604240@nixpkgs.nixlore.dev>
References: <477783@nixpkgs.nixlore.dev> <477783.patch.9e2f7f604240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477783#discussion_r2669068812
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fzf-zsh-plugin";
> +  version = "1.0.0-unstable-2025-12-15";

Do you need any fixes on top of 1.0.0?
