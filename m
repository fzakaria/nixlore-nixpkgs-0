From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 17:14:57 +0000
Message-ID: <514876.rc3203365686@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3197361275@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3197361275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3203365686
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  preConfigure = "autoconf";
> +
> +  configureFlags = [
> +    "--program-prefix=${programPrefix}"
> +  ];
> +
> +  enableParallelBuilding = true;
> +

Yes, I actually had this for all the packages, but I saw some stuff on `nixpkgs` discourse that made it seem like running tests in nixpkgs by default is bad practice.  That's also why `mathic` and `mathicgb` don't use `gtest`.  It's very easy to add back.
