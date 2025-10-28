From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Tue, 28 Oct 2025 19:06:56 +0000
Message-ID: <456511.rc2470743420@nixpkgs.nixlore.dev>
In-Reply-To: <456511.patch.5d07912ccc39@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.patch.5d07912ccc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2470743420
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "PyObjC wrappers for the CoreBluetooth framework on macOS";
> +    homepage = "https://github.com/ronaldoussoren/pyobjc";
> +    license = licenses.mit;
> +    platforms = platforms.darwin;
> +    maintainers = [ ];

add yourself as a maintainer or find a willing adopter
