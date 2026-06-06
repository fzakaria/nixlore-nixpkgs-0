From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: add gpgme as runtimeDeps
Date: Sat, 06 Jun 2026 08:08:13 +0000
Message-ID: <528513.rc3366959968@nixpkgs.nixlore.dev>
In-Reply-To: <528513.patch.36310c6d3609@nixpkgs.nixlore.dev>
References: <528513@nixpkgs.nixlore.dev> <528513.patch.36310c6d3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528513#discussion_r3366959968
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1501,12 +1503,19 @@ assertNoAdditions {
>        nui-nvim
>        plenary-nvim
>      ];
> +    runtimeDeps = [ gpgme ];

This can be removed after the patch

```suggestion
```
