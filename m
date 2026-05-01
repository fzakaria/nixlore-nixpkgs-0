From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.{compiler,packages}.microhs: Support cross
Date: Fri, 01 May 2026 18:30:38 +0000
Message-ID: <515258.rc3174583637@nixpkgs.nixlore.dev>
In-Reply-To: <515258.rc3173353269@nixpkgs.nixlore.dev>
References: <515258@nixpkgs.nixlore.dev> <515258.rc3173353269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515258#discussion_r3174583637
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

Done. I've set `default`'s `ccflags` to the upstream default and `cclibs` to the empty string (upstream uses `-lm`). The `environment` target is copied verbatim from upstream.
