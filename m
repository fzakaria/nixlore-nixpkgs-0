From: "janvotava" <janvotava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timoni: 0.31.0 -> 0.34.0
Date: Fri, 02 Oct 2026 19:43:52 +0000
Message-ID: <566399.rc4169210605@nixpkgs.nixlore.dev>
In-Reply-To: <566399.rc4169138848@nixpkgs.nixlore.dev>
References: <566399@nixpkgs.nixlore.dev> <566399.rc4169138848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566399#discussion_r4169210605
X-GitHub-Login: janvotava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timoni/package.nix b/pkgs/by-name/ti/timoni/package.nix
> @@ -1,25 +1,25 @@
> [...]
>    fetchFromGitHub,
>    installShellFiles,
>    versionCheckHook,
>    nix-update-script,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoLatestModule (finalAttrs: {

Thanks for a feedback. Using pinned version now. Is it better?
