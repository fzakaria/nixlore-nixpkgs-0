From: "GreatSymphonia" <GreatSymphonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnictl: 1.10.6 -> 1.12.1
Date: Sat, 19 Sep 2026 19:17:35 +0000
Message-ID: <565003.rc4054364167@nixpkgs.nixlore.dev>
In-Reply-To: <565003.rc4054240261@nixpkgs.nixlore.dev>
References: <565003@nixpkgs.nixlore.dev> <565003.rc4054240261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565003#discussion_r4054364167
X-GitHub-Login: GreatSymphonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnictl/package.nix b/pkgs/by-name/om/omnictl/package.nix
> @@ -4,20 +4,21 @@
>    buildGoModule,
>    fetchFromGitHub,
>    installShellFiles,
> +  go_1_27,
>  }:
>  
> -buildGoModule rec {
> +buildGoModule.override { go = go_1_27; } rec {

Done, thanks for the pointer — switched to `buildGo127Module`.
