From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dependi-lsp: init at 1.6.1
Date: Sat, 18 Apr 2026 22:24:16 +0000
Message-ID: <503698.rc3105929226@nixpkgs.nixlore.dev>
In-Reply-To: <503698.patch.db8213dc1b7f@nixpkgs.nixlore.dev>
References: <503698@nixpkgs.nixlore.dev> <503698.patch.db8213dc1b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503698#discussion_r3105929226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependi-lsp/package.nix b/pkgs/by-name/de/dependi-lsp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoBuildFlags = [
> +    "--bin"
> +    "dependi-lsp"
> +  ];
> +
> +  # Integration tests require network access.
> +  doCheck = false;
> +

```suggestion

  __structuredAttrs = true;

```
