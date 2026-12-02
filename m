From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nengo-gui: 0.4.9 -> 0.6.0
Date: Wed, 02 Dec 2026 09:01:11 +0000
Message-ID: <526618.rc4767030244@nixpkgs.nixlore.dev>
In-Reply-To: <526618.patch.28e92484ee91@nixpkgs.nixlore.dev>
References: <526618@nixpkgs.nixlore.dev> <526618.patch.28e92484ee91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526618#discussion_r4767030244
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
> @@ -6,14 +6,14 @@
> [...]
>      owner = "nengo";
>      repo = "nengo-gui";
>      tag = "v${version}";
> -    sha256 = "sha256-aBi4roe9pqPmpbW5zrbDoIvyH5mTKgIzL2O5j1+VBMY=";
> +    sha256 = "sha256-nm5rHXKTzVxrhEJ/ajEFC7yMzYicn+5ubeB2fHhoLys=";
>    };
>  
>    propagatedBuildInputs = with python3Packages; [ nengo ];

Similarly, naming this `dependecies` is more common nowadays.
