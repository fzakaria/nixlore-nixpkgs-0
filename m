From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] magi: init at 0.9.0
Date: Thu, 26 Mar 2026 01:39:54 +0000
Message-ID: <496017.rc2991990863@nixpkgs.nixlore.dev>
In-Reply-To: <496017.patch.22edb159e7ac@nixpkgs.nixlore.dev>
References: <496017@nixpkgs.nixlore.dev> <496017.patch.22edb159e7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496017#discussion_r2991990863
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magi/package.nix b/pkgs/by-name/ma/magi/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    openssl
> +    zlib
> +  ];
> +
> +  meta = {
> +    description = "Keyboard-driven Git TUI based on Magit";
> +    homepage = "https://github.com/anddani/magi";
> +    changelog = "https://github.com/anddani/magi/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/anddani/magi/releases/tag/${finalAttrs.src.tag}";
```
