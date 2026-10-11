From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jujutsu: build offline documentation
Date: Sun, 11 Oct 2026 21:22:32 +0000
Message-ID: <515917.rc4243277010@nixpkgs.nixlore.dev>
In-Reply-To: <515917.rc4243199653@nixpkgs.nixlore.dev>
References: <515917@nixpkgs.nixlore.dev> <515917.rc4243199653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515917#discussion_r4243277010
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
> @@ -27,6 +33,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    python3.pkgs.mdx-breakless-lists
> +    python3.pkgs.mdx-truly-sane-lists
> +    python3.pkgs.mike
> +    python3.pkgs.mkdocs-include-markdown-plugin
> +    python3.pkgs.mkdocs-material
> +    python3.pkgs.mkdocs-redirects
> +    python3.pkgs.mkdocs-table-reader-plugin
>    ];

Updated.
