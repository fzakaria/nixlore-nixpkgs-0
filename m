From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.typst-preview: init at 0-unstable-2025-10-13
Date: Thu, 23 Oct 2025 08:10:45 +0000
Message-ID: <454810.rc2454288855@nixpkgs.nixlore.dev>
In-Reply-To: <454810.patch.838c318d3e60@nixpkgs.nixlore.dev>
References: <454810@nixpkgs.nixlore.dev> <454810.patch.838c318d3e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454810#discussion_r2454288855
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/typst-preview/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/typst-preview/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    websocket
> +    f
> +  ];
> +
> +  meta = {
> +    description = "Typst live preview minor mode for emacs";
> +    homepage = "https://github.com/havarddj/typst-preview.el";
> +    license = lib.licenses.unlicense;

Isn't it [`gpl3Plus`][1]?

[1]: https://github.com/havarddj/typst-preview.el/blob/74244aef2545d7bb79b5396dc6503e23e6d239a7/typst-preview.el#L13-L16
