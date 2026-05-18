From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apftool-rs: 0-unstable-2024-01-05 -> 1.2.3
Date: Mon, 18 May 2026 00:06:54 +0000
Message-ID: <518486.rc3255711673@nixpkgs.nixlore.dev>
In-Reply-To: <518486.rc3253438122@nixpkgs.nixlore.dev>
References: <518486@nixpkgs.nixlore.dev> <518486.rc3253438122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518486#discussion_r3255711673
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apftool-rs/package.nix b/pkgs/by-name/ap/apftool-rs/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "1.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "suyulin";
>      repo = "apftool-rs";
> -    rev = "92d8a1b88cb79a53f9e4a70fecee481710d3565b";
> -    hash = "sha256-0+eKxaLKZBRLdydXxUbifFfFncAbthUn7AB8QieWaXM=";
> +    tag = "v1.2.3";

Done in [1843ab1](https://github.com/NixOS/nixpkgs/commit/1843ab145fff53e058eaad07e96c4a54758d0980)
