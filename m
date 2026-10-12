From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle_9: add riscv64-linux support
Date: Mon, 12 Oct 2026 22:42:55 +0000
Message-ID: <570825.rc4252981950@nixpkgs.nixlore.dev>
In-Reply-To: <570825.patch.14e339c52234@nixpkgs.nixlore.dev>
References: <570825@nixpkgs.nixlore.dev> <570825.patch.14e339c52234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570825#discussion_r4252981950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -369,6 +370,20 @@ let
>  
>    # Calls the generated Gradle package with default arguments.
>    mkGradle = args: callPackage (mkGradle' args) { };
> +
> +  # gradle 9 ships native-platform 0.22-milestone-29

But why is the condition than only on riscv?
