From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mppenc: init at 1.16
Date: Tue, 24 Mar 2026 23:10:40 +0000
Message-ID: <503190.rc2984836952@nixpkgs.nixlore.dev>
In-Reply-To: <503190.patch.4487f8fa92f3@nixpkgs.nixlore.dev>
References: <503190@nixpkgs.nixlore.dev> <503190.patch.4487f8fa92f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503190#discussion_r2984836952
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mppenc/package.nix b/pkgs/by-name/mp/mppenc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://files.musepack.net/source/mppenc-${finalAttrs.version}.tar.bz2";
> +    hash = "sha256-+QeBhWynts4exwMzIfrbzQT+Jk0DScILSa0F98smVa0=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];

- Please follow the steps from https://github.com/NixOS/nixpkgs/issues/445447
