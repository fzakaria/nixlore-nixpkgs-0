From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 15:57:42 +0000
Message-ID: <428733.rc2237072459@nixpkgs.nixlore.dev>
In-Reply-To: <428733.patch.4a32f944c9a3@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.patch.4a32f944c9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2237072459
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -17,24 +17,28 @@
>    python-dotenv,
>    rich,
>    typer,
> +  cyclopts,
> +  pyperclip,

Nit: let's keep the list sorted ;)
