From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Fri, 14 Aug 2026 21:31:03 +0000
Message-ID: <551688.rc3787287022@nixpkgs.nixlore.dev>
In-Reply-To: <551688.patch.a52fbf2287a0@nixpkgs.nixlore.dev>
References: <551688@nixpkgs.nixlore.dev> <551688.patch.a52fbf2287a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551688#discussion_r3787287022
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -22,17 +23,16 @@ let
> [...]
>    pname = "nanoboyadvance";
> -  version = "1.8.2";
> +  version = "1.8.3";
>  
> -  src = fetchFromGitHub {
> -    owner = "nba-emu";
> -    repo = "NanoBoyAdvance";
> +  src = fetchgit {

Can this use `fetchFromCodeberg` instead? https://nixos.org/manual/nixpkgs/stable/#fetchfromgitea
