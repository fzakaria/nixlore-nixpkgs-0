From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-09-18, pdfjs: init at 6.3.289, skia: 144-unstable-2025-12-02 -> 148-unstable-2026-04-14
Date: Thu, 17 Sep 2026 16:11:55 +0000
Message-ID: <562350.rc4039074819@nixpkgs.nixlore.dev>
In-Reply-To: <562350.patch.19dfffa7e281@nixpkgs.nixlore.dev>
References: <562350@nixpkgs.nixlore.dev> <562350.patch.19dfffa7e281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350#discussion_r4039074819
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfjs/package.nix b/pkgs/by-name/pd/pdfjs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "pdfjs";
> +  version = "6.3.289";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchzip {
> +    url = "https://github.com/mozilla/pdf.js/releases/download/v${finalAttrs.version}/pdfjs-${finalAttrs.version}-dist.zip";

since we're fetching a prebuilt, let's set [meta.sourceProvenance](https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance)
