From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-mcp-server: 0.8.1 -> 1.0.1
Date: Sun, 15 Mar 2026 20:59:09 +0000
Message-ID: <500209.rc2937343789@nixpkgs.nixlore.dev>
In-Reply-To: <500209.patch.09837f80d490@nixpkgs.nixlore.dev>
References: <500209@nixpkgs.nixlore.dev> <500209.patch.09837f80d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500209#discussion_r2937343789
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-mcp-server/package.nix b/pkgs/by-name/gi/gitea-mcp-server/package.nix
> @@ -1,21 +1,22 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo126Module,

Go 1.26 is required.
