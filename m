From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: 0-unstable-2025-10-31 -> 0-unstable-2025-12-27
Date: Wed, 31 Dec 2025 14:28:31 +0000
Message-ID: <475611.rc2655478255@nixpkgs.nixlore.dev>
In-Reply-To: <475611.patch.94617c5739d5@nixpkgs.nixlore.dev>
References: <475611@nixpkgs.nixlore.dev> <475611.patch.94617c5739d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475611#discussion_r2655478255
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -765,12 +765,12 @@ final: prev: {
> [...]
> -    version = "2025-11-21";
> +    version = "0-unstable-2025-11-21";
>      src = fetchFromGitHub {
>        owner = "p00f";
>        repo = "alabaster.nvim";
>        rev = "1fc9e29fbbce94f127cc8b21960b7e3c85187960";
> -      sha256 = "0jm5rlc1j4gni8qgcba0ssdnakdpl0hrqlm61xmipv0k2sr3wy2y";
> +      hash = "sha256-Xng+shYT7BtrD6ZSnCGgt01lm9ZALfYwivYRGRjNpUo=";

These changes are unrelated, right?
It would be better to move them to a dedicated commit: `vimPlugins.alabaster-nvim: fix version scheme and use hash in src`
