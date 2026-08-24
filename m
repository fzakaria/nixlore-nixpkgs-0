From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-session: 4.1.5-1 -> 4.2.0-1
Date: Mon, 24 Aug 2026 18:21:39 +0000
Message-ID: <556134.rc3846270204@nixpkgs.nixlore.dev>
In-Reply-To: <556134@nixpkgs.nixlore.dev>
References: <556134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556134#discussion_r3846270204
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
> @@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
>      neovim-unwrapped
>      procps # for nvim_get_proc() which uses ps(1)
>      util-linux
> +    writableTmpDirAsHomeHook

I do not understand why this is needed. The test suite of nvimpager sets up a temp location for itself, see test/helpers.lua.

I can build nvimpager in the nixpkg-review shell with and without this line.  

Can you explain why you needed it?  What are the fallback log of neovim you mention and who needs them for what?
