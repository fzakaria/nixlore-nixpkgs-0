From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Mon, 25 Aug 2025 18:53:30 +0000
Message-ID: <429821.rc2298861991@nixpkgs.nixlore.dev>
In-Reply-To: <429821.patch.54dcb2f35347@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev> <429821.patch.54dcb2f35347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#discussion_r2298861991
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5187,6 +5187,8 @@ self: super: with self; {
>  
>    flasgger = callPackage ../development/python-modules/flasgger { };
>  
> +  flash-attention = callPackage ../development/python-modules/flash-attention { };

I’d recommend `flash-attn` to match the name of the Python package.
