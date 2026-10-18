From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Sun, 18 Oct 2026 14:36:38 +0000
Message-ID: <575004.rc4307425656@nixpkgs.nixlore.dev>
In-Reply-To: <575004.patch.b9d5e6607198@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev> <575004.patch.b9d5e6607198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#discussion_r4307425656
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp-types/default.nix b/pkgs/development/python-modules/mcp-types/default.nix
> @@ -32,12 +32,12 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  # tested by mcp
>    doCheck = false;
>  
>    meta = {
>      description = "Model Context Protocol wire types";
>      homepage = "https://github.com/modelcontextprotocol/python-sdk/tree/main/src/mcp-types";
> -    inherit (mcp_2.meta) changelog license maintainers;
> +    inherit (mcp.meta) changelog license maintainers;

should we also inherit `platforms`?
