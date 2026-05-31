From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claudia-statusline: init at 2.16.0
Date: Sun, 31 May 2026 01:01:40 +0000
Message-ID: <454990.rc3329541046@nixpkgs.nixlore.dev>
In-Reply-To: <454990.patch.08917138550d@nixpkgs.nixlore.dev>
References: <454990@nixpkgs.nixlore.dev> <454990.patch.08917138550d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454990#discussion_r3329541046
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claudia-statusline/package.nix b/pkgs/by-name/cl/claudia-statusline/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "claudia-statusline";
> +  version = "2.16.0";

[v2.22.1](https://github.com/hagan/claudia-statusline/releases/tag/v2.22.1) is out if you wanna bump
