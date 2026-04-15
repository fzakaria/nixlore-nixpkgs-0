From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 22:27:13 +0000
Message-ID: <510357.rc3089757766@nixpkgs.nixlore.dev>
In-Reply-To: <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3089757766
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -8205,12 +8205,12 @@ final: prev: {
> [...]
> +    version = "2.1.0-unstable-2026-04-14";
>      src = fetchFromGitHub {
>        owner = "azratul";
>        repo = "live-share.nvim";
> -      rev = "1f6fea7674150c5bf7f8a0558bee0905b80ab90b";
> -      hash = "sha256-VIzM7pdCVV5NGKa103KeLurEiZ2+2lHvFvGuxP144WE=";
> +      rev = "71360fdcee2e517ac5db92e8260ec3d7e25065dd";
> +      hash = "sha256-TxjS68iaat+zgpF4L7Wp7y7PgW4mrc6MrvxxQBK3zsk=";

```
vimplugin-live-share.nvim-2.1.0-unstable> WARNING: /nix/store/l2mhkl6y6dd0fjdf05dsyiqsbl2f2lk9-neovim-unwrapped-0.12.1/bin/nvim is loading libcrypto in an unsafe way
vimplugin-live-share.nvim-2.1.0-unstable> /nix/store/jmzy7an6nydb362gd3hk4n9pqddjy11q-neovim-require-check-hook/nix-support/setup-hook: line 63:  5639 Abort trap: 6              /nix/store/l2mhkl6y6dd0fjdf05dsyiqsbl2f2lk9-neovim-unwrapped-0.12.1/bin/nvim -es --headless -n -u NONE -i NONE --clean -V1 --cmd "set rtp+=$out,${deps// /,}" --cmd "set rtp+=$out,${nativeCheckInputs// /,}" --cmd "set rtp+=$out,${checkInputs// /,}" --cmd "lua require('$name')"
vimplugin-live-share.nvim-2.1.0-unstable> Failed to require module: live-share
```

a few modules with this error
