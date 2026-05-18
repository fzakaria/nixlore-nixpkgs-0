From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geoarrow-rust: init at 0.6.1
Date: Mon, 18 May 2026 23:20:02 +0000
Message-ID: <519849.rc3262739789@nixpkgs.nixlore.dev>
In-Reply-To: <519849.patch.9eabe4215e06@nixpkgs.nixlore.dev>
References: <519849@nixpkgs.nixlore.dev> <519849.patch.9eabe4215e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519849#discussion_r3262739789
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6204,6 +6200,11 @@ self: super: with self; {
>  
>    geoarrow-pyarrow = callPackage ../development/python-modules/geoarrow-pyarrow { };
>  
> +  geoarrow-rust-core =
> +    (callPackage ../development/python-modules/geoarrow-rust { }).geoarrow-rust-core;

Use the `inherit (callPackage ...) foo bar;` pattern.
