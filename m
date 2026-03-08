From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Sun, 08 Mar 2026 11:09:50 +0000
Message-ID: <497817.rc2901692092@nixpkgs.nixlore.dev>
In-Reply-To: <497817.patch.5517af77e556@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev> <497817.patch.5517af77e556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#discussion_r2901692092
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
> @@ -48,7 +48,7 @@ buildBazelPackage rec {
>      hash =
>        {
>          aarch64-linux = "sha256-aGfFbeosrWhNqiHV9ng59DeMZSGjaylPRfolxatauJE";
> -        x86_64-linux = "sha256-nbHHkgN4O8bWZzrpQUMZbm4+iRffqdfu7C1kkLJ3GDQ=";
> +        x86_64-linux = "sha256-Ip0AJuds0FiBVtgpgrYAWxHyDQjsY5lz/VsjEn5hnnc=";

has merge conflict with master, probably exactly because of the gzip issue. Will need to be resolved before merge
