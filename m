From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Mon, 12 Jan 2026 15:05:50 +0000
Message-ID: <478676.rc2682672738@nixpkgs.nixlore.dev>
In-Reply-To: <478676.patch.972e6ce7adf3@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev> <478676.patch.972e6ce7adf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#discussion_r2682672738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -23,6 +26,8 @@ buildNpmPackage (finalAttrs: {
>  
>    strictDeps = true;
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +

That seems to be not used actually, or?
