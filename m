From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Fri, 30 Oct 2026 00:03:01 +0000
Message-ID: <567684.rc4419154105@nixpkgs.nixlore.dev>
In-Reply-To: <567684.patch.1446f01b9ad4@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.patch.1446f01b9ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4419154105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
> @@ -46,7 +48,9 @@
>    # tests
>    anyio,
>  }:
> -
> +let
> +  mcp = mcp_1;
> +in

```suggestion

```
