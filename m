From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Fri, 30 Oct 2026 22:13:26 +0000
Message-ID: <563759.rc4428930958@nixpkgs.nixlore.dev>
In-Reply-To: <563759.rc4419458940@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev> <563759.rc4419458940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#discussion_r4428930958
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-mcp/package.nix b/pkgs/by-name/zo/zotero-mcp/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    pdf = [
> +      ebooklib
> +      pymupdf
> +    ];
> +    scite = [
> +      requests
> +    ];
> +  };

Not needed (see comment above)
