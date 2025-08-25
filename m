From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Mon, 25 Aug 2025 15:50:01 +0000
Message-ID: <436597.rc2298473465@nixpkgs.nixlore.dev>
In-Reply-To: <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2298473465
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/package.nix b/pkgs/by-name/lo/log4brains/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  #
> +  # Not copying the full node_modules yields:
> +  # Error: Cannot find module 'chalk'
> +  #
> +  # The log4brains version in src/ and the default install differ,
> +  # hence remove the copied version and let installPhase handle it.
> +  #
> +  # Setting `yarnKeepDevDeps = true` does not retain all required dependencies.

btw I'd recommend opening an issue wrt to this
