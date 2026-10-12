From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.5 -> 0.12.6
Date: Mon, 12 Oct 2026 06:49:02 +0000
Message-ID: <572220.rc4245320077@nixpkgs.nixlore.dev>
In-Reply-To: <572220.patch.d8d06f237db6@nixpkgs.nixlore.dev>
References: <572220@nixpkgs.nixlore.dev> <572220.patch.d8d06f237db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572220#discussion_r4245320077
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
> @@ -47,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
>      neovim-unwrapped
>      procps # for nvim_get_proc() which uses ps(1)
>      util-linux
> +    # Newer neovim versions seem to create the log file unconditionally so the

suggestion:

```nix
# Neovim needs a home directory to create a log file
```

See [the styleguide](https://github.com/NixOS/nixpkgs/blob/bbae342d205938e491d180ec4e956fba4d217e2a/doc/styleguide.md#grammar-and-style) for internal/external documentation.
