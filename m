From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle_9: add riscv64-linux support
Date: Tue, 13 Oct 2026 11:06:34 +0000
Message-ID: <570825.rc4257841366@nixpkgs.nixlore.dev>
In-Reply-To: <570825.rc4252981950@nixpkgs.nixlore.dev>
References: <570825@nixpkgs.nixlore.dev> <570825.rc4252981950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570825#discussion_r4257841366
X-GitHub-Login: liberodark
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

Hi, @wegank 

I’ve already answered this question and stated that I could do it, but it isn't the goal of my current PR.
I still need to do some work on gradle and run various additional validations before making it unconditional; it will take time to verify that there are no regressions across all architectures.
However, I did mention that I would likely look into it once my riscv ports are finished.

Best Regards
