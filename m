From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.{compiler,packages}.microhs: Support cross
Date: Fri, 01 May 2026 14:14:38 +0000
Message-ID: <515258.rc3173503642@nixpkgs.nixlore.dev>
In-Reply-To: <515258.rc3173353269@nixpkgs.nixlore.dev>
References: <515258@nixpkgs.nixlore.dev> <515258.rc3173353269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515258#discussion_r3173503642
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/targets.conf b/pkgs/development/compilers/microhs/targets.conf
> @@ -0,0 +1,5 @@
> +[default]
> +cc = "$CC"
> +ccflags = "$CCFLAGS"
> +cclibs = "$CCLIBS"

`$CC` is set and that's why this works. For the other two, I couldn't find a listing of flags available in `stdenv`, so I guessed. I could set `ccflags` and `cclibs` to the microhs defaults for the upstream `environment` target instead?
