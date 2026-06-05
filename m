From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Fri, 05 Jun 2026 11:31:36 +0000
Message-ID: <461881.rc3362344461@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3343737241@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3343737241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3362344461
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  jdk17,
> +  jdk8,
> +
> +  additionalLibraries ? [ ],
> +  additionalBinaries ? [ ],
> +
> +  polymc-unwrapped,
> +  kdePackages,

extra-cmake-modules is under kdePackages btw
