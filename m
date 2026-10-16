From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimax-mcp: 0-unstable-2026-03-19 -> 0-unstable-2026-08-20
Date: Fri, 16 Oct 2026 23:11:07 +0000
Message-ID: <568836.rc4300134218@nixpkgs.nixlore.dev>
In-Reply-To: <568836.rc4299239216@nixpkgs.nixlore.dev>
References: <568836@nixpkgs.nixlore.dev> <568836.rc4299239216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568836#discussion_r4300134218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimax-mcp/package.nix b/pkgs/by-name/mi/minimax-mcp/package.nix
> @@ -6,20 +6,20 @@
> [...]
>    };
>  
>    pyproject = true;
>    build-system = [ python3Packages.setuptools ];
>  
>    dependencies = with python3Packages; [
> -    mcp
> +    mcp_2

Why should it not be allowed? This is a leaf package.
