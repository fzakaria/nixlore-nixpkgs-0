From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Fri, 01 Aug 2025 00:21:10 +0000
Message-ID: <428733.rc2246617147@nixpkgs.nixlore.dev>
In-Reply-To: <428733.patch.4a32f944c9a3@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.patch.4a32f944c9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2246617147
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -49,10 +53,12 @@ buildPythonPackage rec {
> [...]
>      exceptiongroup
>      httpx
>      mcp
>      openapi-pydantic
> +    pyperclip
>      python-dotenv
>      rich
>      typer

No longer depends on `typer`, also new dependency on `pydantic` and `pydantic.optional-dependencies.email`
