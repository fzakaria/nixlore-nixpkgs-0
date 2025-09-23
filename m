From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: add baseline release
Date: Tue, 23 Sep 2025 16:42:53 +0000
Message-ID: <441599.rc2372908059@nixpkgs.nixlore.dev>
In-Reply-To: <441599.rc2372616012@nixpkgs.nixlore.dev>
References: <441599@nixpkgs.nixlore.dev> <441599.rc2372616012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441599#discussion_r2372908059
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -316,6 +316,8 @@ with pkgs;
>    buildFHSEnvChroot = callPackage ../build-support/build-fhsenv-chroot { }; # Deprecated; use buildFHSEnv/buildFHSEnvBubblewrap
>    buildFHSEnvBubblewrap = callPackage ../build-support/build-fhsenv-bubblewrap { };
>  
> +  bunBaseline = pkgs.bun.passthru.baseline;

Good catch, I agree with this also.
