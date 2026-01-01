From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: fix build by pinning nodejs to v22
Date: Thu, 01 Jan 2026 03:04:36 +0000
Message-ID: <475776.rc2656057117@nixpkgs.nixlore.dev>
In-Reply-To: <475776.patch.e29bd3cd9a71@nixpkgs.nixlore.dev>
References: <475776@nixpkgs.nixlore.dev> <475776.patch.e29bd3cd9a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475776#discussion_r2656057117
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -17,6 +18,8 @@ buildNpmPackage (finalAttrs: {
>  
>    dontNpmBuild = true;
>  
> +  nodejs = nodejs_22;

Document reason
