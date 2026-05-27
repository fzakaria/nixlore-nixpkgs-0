From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Wed, 27 May 2026 19:12:18 +0000
Message-ID: <524851.rc3313240711@nixpkgs.nixlore.dev>
In-Reply-To: <524851.patch.a290c16d9ad4@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev> <524851.patch.a290c16d9ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#discussion_r3313240711
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1366,6 +1366,54 @@ assertNoAdditions {
> [...]
> +      "diffview.vcs.init"
> +      "diffview.vcs.utils"
> +    ];
> +
> +    doInstallCheck = true;
> +    meta = old.meta // {
> +      license = lib.licenses.gpl3Plus;
> +    };

I think it would be better to explain what this package is and how it is different from the original

```suggestion
    meta = old.meta // {
      description = "Cycle through diffs for all modified files for any git rev (dlyongemallo's active fork)";
      license = lib.licenses.gpl3Plus;
    };
```
