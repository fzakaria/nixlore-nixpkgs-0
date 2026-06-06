From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.*: ensure `passthru.vimPlugin = true`
Date: Sat, 06 Jun 2026 19:53:28 +0000
Message-ID: <528883.rc3368144452@nixpkgs.nixlore.dev>
In-Reply-To: <528883.patch.3cf8ae56a23a@nixpkgs.nixlore.dev>
References: <528883@nixpkgs.nixlore.dev> <528883.patch.3cf8ae56a23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528883#discussion_r3368144452
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/vim/default.nix b/pkgs/test/vim/default.nix
> @@ -28,4 +24,32 @@ lib.recurseIntoAttrs {
>      name = "vim-with-vim-addon-nix";
>      vimrcConfig.packages.myVimPackage.start = with vimPlugins; [ vim-nix ];
>    };
> +
> +  # test that all vimPlugins have `passthru.vimPlugin = true`
> +  test_vimPlugins =

```suggestion
  test-all-plugins-have-vimPlugin-true =
```
