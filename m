From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-zsh-plugin: init at 1.0.0-unstable-2025-12-15
Date: Wed, 07 Jan 2026 16:26:28 +0000
Message-ID: <477783.rc2669136843@nixpkgs.nixlore.dev>
In-Reply-To: <477783.rc2669068812@nixpkgs.nixlore.dev>
References: <477783@nixpkgs.nixlore.dev> <477783.rc2669068812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477783#discussion_r2669136843
X-GitHub-Login: hatch01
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

The release description is  : 
> Create a release version so this plugin can be added to [brew](https://brew.sh/) per https://github.com/unixorn/fzf-zsh-plugin/issues/118

And all the installation instructions say to use the latest commit.
So I thought it would be better to stay as close as possible to the official installation instructions.
