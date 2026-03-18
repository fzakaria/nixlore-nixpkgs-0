From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghq: 1.8.1 -> 1.9.4
Date: Wed, 18 Mar 2026 20:33:27 +0000
Message-ID: <501059.rc2956071354@nixpkgs.nixlore.dev>
In-Reply-To: <501059.patch.14a7e0199357@nixpkgs.nixlore.dev>
References: <501059@nixpkgs.nixlore.dev> <501059.patch.14a7e0199357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501059#discussion_r2956071354
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
> @@ -7,20 +7,21 @@
>    testers,
>    nix-update-script,
>    ghq,
> +  go_1_26,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoModule.override { go = go_1_26; } (finalAttrs: {

Use `buildGo126Module`
