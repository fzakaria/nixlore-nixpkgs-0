From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.5 -> 0.12.6
Date: Mon, 12 Oct 2026 12:37:52 +0000
Message-ID: <572220.rc4248077721@nixpkgs.nixlore.dev>
In-Reply-To: <572220.rc4245320077@nixpkgs.nixlore.dev>
References: <572220@nixpkgs.nixlore.dev> <572220.rc4245320077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572220#discussion_r4248077721
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
> @@ -47,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
>      neovim-unwrapped
>      procps # for nvim_get_proc() which uses ps(1)
>      util-linux
> +    # Newer neovim versions seem to create the log file unconditionally so the

This is a nit for a comment I didn’t even write. Also, this isn't documentation.
