From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim[-unwrapped]: 0.11.2 -> 0.11.3
Date: Mon, 14 Jul 2025 16:38:10 +0000
Message-ID: <425092.c3070235380@nixpkgs.nixlore.dev>
In-Reply-To: <425092@nixpkgs.nixlore.dev>
References: <425092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425092#issuecomment-3070235380
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `luaPackages.rocks-dev-nvim` still fails
> 
> ```
> $ nix-build -A luaPackages.rocks-dev-nvim
> this derivation will be built:
>   /nix/store/w09dss6px180b391qj0c4rdhllk5rpb4-lua5.2-rocks-dev.nvim-1.8.0-1.drv
> building '/nix/store/w09dss6px180b391qj0c4rdhllk5rpb4-lua5.2-rocks-dev.nvim-1.8.0-1.drv'...
> structuredAttrs is enabled
> Sourcing luarocks-check-hook.sh
> Running phase: unpackPhase
> unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
> source root is source
> Running phase: patchPhase
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> Running phase: configurePhase
> Running phase: buildPhase
> Running phase: checkPhase
> E5113: Error while calling lua chunk: ...86mav-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: pl.path requires LuaFileSystem
> stack traceback:
>         [C]: in function 'error'
>         ...86mav-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: in main chunk
>         [C]: in function 'require'
>         ...z1-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: in main chunk
>         [C]: in function 'require'
>         ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
>         ...7s4vyfkbr2q1nw0p7p0am9m6whs-lua5.2-nlua-0.3.1-1/bin/nlua:89: in main chunk
> ```

It's because I have not rebased my branch on `master`, but if you do it locally, it should work.
