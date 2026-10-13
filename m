From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle_9: add riscv64-linux support
Date: Tue, 13 Oct 2026 11:21:59 +0000
Message-ID: <570825.rc4257981192@nixpkgs.nixlore.dev>
In-Reply-To: <570825.rc4252981950@nixpkgs.nixlore.dev>
References: <570825@nixpkgs.nixlore.dev> <570825.rc4252981950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570825#discussion_r4257981192
X-GitHub-Login: wegank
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

That's exactly what I meant (sorry if that was misleading); this can be done in a future PR.
