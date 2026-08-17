From: "ejalxndr" <ejalxndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Mon, 17 Aug 2026 21:19:25 +0000
Message-ID: <538226.rc3798879241@nixpkgs.nixlore.dev>
In-Reply-To: <538226.rc3795866446@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.rc3795866446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r3798879241
X-GitHub-Login: ejalxndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    ninja
> +    pkg-config
> +    bun
> +    nodejs
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DISTRO_NIX" true)

Agreed, I had actually addressed this, but the commit must have gotten lost/never pushed.
