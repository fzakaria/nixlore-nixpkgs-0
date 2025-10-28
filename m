From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Tue, 28 Oct 2025 19:07:12 +0000
Message-ID: <456511.rc2470744271@nixpkgs.nixlore.dev>
In-Reply-To: <456511.patch.90fd100ec4fa@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.patch.90fd100ec4fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2470744271
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-libdispatch/default.nix b/pkgs/development/python-modules/pyobjc-framework-libdispatch/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "PyObjC wrappers for the libdispatch framework on macOS";
> +    homepage = "https://github.com/ronaldoussoren/pyobjc";
> +    license = licenses.mit;
> +    platforms = platforms.darwin;
> +    maintainers = [ ];

above
