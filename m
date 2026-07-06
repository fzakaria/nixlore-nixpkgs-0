From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/nixos-render-docs: replace inline tocs with collapsible sidebar
Date: Mon, 06 Jul 2026 17:53:55 +0000
Message-ID: <537810.c4895978282@nixpkgs.nixlore.dev>
In-Reply-To: <537810@nixpkgs.nixlore.dev>
References: <537810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537810#issuecomment-4895978282
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hsjobeki Please fix these three missed lines in `pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py`, see https://github.com/hsjobeki/nixpkgs/blob/e4f7bfed18b5a9b5532cfbcab7f02df338e40545/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py#L758-L761:
> 
> ```python
>     p.add_argument('--toc-depth', nargs='?', action=_DeprecatedDepthFlag, default=None)
>     p.add_argument('--chunk-toc-depth', nargs='?', action=_DeprecatedDepthFlag, default=None)
>     p.add_argument('--section-toc-depth', nargs='?', action=_DeprecatedDepthFlag, default=None)
> ```

Sorry what do you mean by "fix missed lines" ?
