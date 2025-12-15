From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ron-lsp: init at 0.1.1
Date: Mon, 15 Dec 2025 17:10:06 +0000
Message-ID: <471068.rc2620203158@nixpkgs.nixlore.dev>
In-Reply-To: <471068.r3579273049@nixpkgs.nixlore.dev>
References: <471068@nixpkgs.nixlore.dev> <471068.r3579273049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471068#discussion_r2620203158
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ron-lsp/package.nix b/pkgs/by-name/ro/ron-lsp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.1.1";
> +
> +  # https://github.com/jasonjmcghee/ron-lsp
> +  src = fetchFromGitHub {
> +    owner = "jasonjmcghee";
> +    repo = "ron-lsp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-RHQ98+6cLODVGWHRb8/Ved5ipk5imXW4e/pI2ms2Cq0=";

```suggestion
    hash = "sha256-c+cJrXINuoK+NR1rMSrOeZqZzrEcg/brSTKSTu5mNr4=";
```

This hash seems to be wrong. The fetchers will not re-download the path if already present in your store so it may be that it looked like it was working on your end.
