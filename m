From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coc-{explorer,git,sh,spell-checker}: migrate from nodePackages
Date: Thu, 02 Oct 2025 15:47:15 +0000
Message-ID: <447826.rc2399274032@nixpkgs.nixlore.dev>
In-Reply-To: <447826.patch.c82863e17ded@nixpkgs.nixlore.dev>
References: <447826@nixpkgs.nixlore.dev> <447826.patch.c82863e17ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447826#discussion_r2399274032
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coc-sh/package.nix b/pkgs/by-name/co/coc-sh/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    # Ensure that all packages have `resolved` and `integrity` fields
> +    ./fix-package-lock.patch
> +  ];
> +
> +  npmDepsHash = "sha256-N8bXRtTEKu9yuUnfv4oIokM74KWnqfTLVh5EvS0b1sw=";
> +
> +  meta = {
> +    description = "SH language server extension using bash-language-server for coc.nvim";

A small nitpick

```suggestion
    description = "bash-language-server for coc.nvim";
```
