From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Tue, 02 Sep 2025 00:41:25 +0000
Message-ID: <436358.rc2314695326@nixpkgs.nixlore.dev>
In-Reply-To: <436358.rc2296608212@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.rc2296608212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2314695326
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -219,119 +317,28 @@ rec {
>          // meta;
>      });
>  
> +  # Calls the generated Gradle package with default arguments.
> +  gen' = args: callPackage (gen args) { };
> +in

I thought about this but have to think about the transformation a little more. Probably would be a separate PR.
