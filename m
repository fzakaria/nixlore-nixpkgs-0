From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnreader: init at 1.0
Date: Fri, 13 Feb 2026 14:53:05 +0000
Message-ID: <490109.rc2804618056@nixpkgs.nixlore.dev>
In-Reply-To: <490109.rc2804577542@nixpkgs.nixlore.dev>
References: <490109@nixpkgs.nixlore.dev> <490109.rc2804577542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490109#discussion_r2804618056
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lnreader/package.nix b/pkgs/by-name/ln/lnreader/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "Lightweight, fast and responsive terminal PDF/EPUB viewer with image support";
> +    homepage = "https://github.com/Yujonpradhananga/CLI-PDF-EPUB-reader";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

Make sure when you add yourself to keep the maintainers list commit separate from the package init aka `maintainers: add <handle>`.
