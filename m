From: "wduo87391" <wduo87391@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 16:08:29 +0000
Message-ID: <524799.rc3312143699@nixpkgs.nixlore.dev>
In-Reply-To: <524799.rc3311970134@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.rc3311970134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3312143699
X-GitHub-Login: wduo87391
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    openssl
> +    webkitgtk_4_1
> +  ];
> +
> +  cargoRoot = "app/src-tauri";
> +  buildAndTestSubdir = finalAttrs.cargoRoot;
> +
> +  doCheck = false;

I'm very sorry, this issue was caused by AI hallucination. I personally know that this line is unnecessary. The application was tested without network access （at least on linux）----translate by deepaeek.
