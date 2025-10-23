From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.typst-preview: init at 0-unstable-2025-10-13
Date: Thu, 23 Oct 2025 08:20:28 +0000
Message-ID: <454810.rc2454312396@nixpkgs.nixlore.dev>
In-Reply-To: <454810.rc2454288855@nixpkgs.nixlore.dev>
References: <454810@nixpkgs.nixlore.dev> <454810.rc2454288855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454810#discussion_r2454312396
X-GitHub-Login: panchoh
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

[Indeed](https://github.com/havarddj/typst-preview.el/blob/main/LICENSE.md).
