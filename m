From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecrawl-mcp: 3.24.0 -> 3.36.1
Date: Sun, 23 Aug 2026 08:20:07 +0000
Message-ID: <555323.rc3838055864@nixpkgs.nixlore.dev>
In-Reply-To: <555323.patch.4ccb0b3c818f@nixpkgs.nixlore.dev>
References: <555323@nixpkgs.nixlore.dev> <555323.patch.4ccb0b3c818f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555323#discussion_r3838055864
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecrawl-mcp/package.nix b/pkgs/by-name/fi/firecrawl-mcp/package.nix
> @@ -15,7 +15,7 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "firecrawl-mcp";
> -  version = "3.24.0";
> +  version = "3.2.1";

Only version has changed and it's gone backwards.
Update script needs fixing
