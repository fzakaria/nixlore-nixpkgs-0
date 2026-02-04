From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-clap: 0.54 -> 0.55
Date: Wed, 04 Feb 2026 19:57:59 +0000
Message-ID: <486999.rc2765756625@nixpkgs.nixlore.dev>
In-Reply-To: <486999.patch.a76ae39b0632@nixpkgs.nixlore.dev>
References: <486999@nixpkgs.nixlore.dev> <486999.patch.a76ae39b0632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486999#discussion_r2765756625
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
> @@ -33,21 +33,21 @@ let
> [...]
>      cargoPatches = [
> +      # TODO: remove after next release
> +      # https://github.com/liuchengxu/vim-clap/issues/1121
>        (fetchpatch {
> -        name = "rust-1.80";
> -        url = "https://github.com/liuchengxu/vim-clap/commit/3e8d001f5c9be10e4bb680a1d409326902c96c10.patch";
> -        hash = "sha256-qMflfQEssH4OGXmLFUcQwzbYWgPD0S/pClb35ZRUaPM=";
> +        url = "https://github.com/liuchengxu/vim-clap/commit/b95d4a3f9371271096553df1240b3f59a2dc99ec.patch";

Without that, the patch may be slightly different in the future

```suggestion
        url = "https://github.com/liuchengxu/vim-clap/commit/b95d4a3f9371271096553df1240b3f59a2dc99ec.patch?full_index=1";
```
