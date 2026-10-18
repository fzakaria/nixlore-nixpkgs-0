From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Sun, 18 Oct 2026 15:59:04 +0000
Message-ID: <575004.rc4307695017@nixpkgs.nixlore.dev>
In-Reply-To: <575004.rc4307421683@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev> <575004.rc4307421683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#discussion_r4307695017
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
> @@ -172,6 +172,7 @@ buildPythonPackage (finalAttrs: {
>    doCheck = pythonAtLeast "3.14";
>  
>    meta = {
> +    broken = lib.versionAtLeast mcp.version "2";

Yes.
