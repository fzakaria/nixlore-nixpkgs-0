From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 02:29:15 +0000
Message-ID: <428733.rc2234420272@nixpkgs.nixlore.dev>
In-Reply-To: <428733.patch.084630f0e9a9@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.patch.084630f0e9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2234420272
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
> @@ -129,6 +115,9 @@ buildPythonPackage rec {
>      description = "Official Python SDK for Model Context Protocol servers and clients";
>      homepage = "https://github.com/modelcontextprotocol/python-sdk";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ josh ];
> +    maintainers = with lib.maintainers; [
> +      bryanhonof

🙏🏻
