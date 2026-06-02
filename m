From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Tue, 02 Jun 2026 12:26:49 +0000
Message-ID: <524851.rc3341135085@nixpkgs.nixlore.dev>
In-Reply-To: <524851.patch.a290c16d9ad4@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev> <524851.patch.a290c16d9ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#discussion_r3341135085
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -5235,6 +5235,19 @@ final: prev: {
> [...]
> +    version = "0.34";
> +    src = fetchFromGitHub {
> +      owner = "dlyongemallo";
> +      repo = "diffview-plus.nvim";
> +      tag = "v0.34";
> +      hash = "sha256-M3Hf4y9HGFquBOK/Stv5FIxoVYX4aoO4dbbYQNPhisk=";
> +    };
> +    meta.homepage = "https://github.com/dlyongemallo/diffview.nvim/";

```suggestion
    meta.homepage = "https://github.com/dlyongemallo/diffview-plus.nvim/";
```
