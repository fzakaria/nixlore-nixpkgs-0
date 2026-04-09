From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: remove ? null, remove empty list; suitesparse_5_3: drop alias
Date: Thu, 09 Apr 2026 01:06:39 +0000
Message-ID: <507472.rc3054970256@nixpkgs.nixlore.dev>
In-Reply-To: <507472.patch.5957cf94ee00@nixpkgs.nixlore.dev>
References: <507472@nixpkgs.nixlore.dev> <507472.patch.5957cf94ee00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507472#discussion_r3054970256
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -36,14 +36,13 @@ effectiveStdenv.mkDerivation rec {
>      sha256 = "sha256-Anen1YtXsSPhk8DpA4JtADIz9m8oXFl9umlkb4iImf8=";
>    };
>  
> -  nativeBuildInputs = [
> -  ]

could be left as is, but 👌🏿
