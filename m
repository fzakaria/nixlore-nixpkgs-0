From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uzdoom: init at 4.14.3
Date: Sun, 30 Nov 2025 02:19:08 +0000
Message-ID: <466404.rc2573300897@nixpkgs.nixlore.dev>
In-Reply-To: <466404.rc2573297118@nixpkgs.nixlore.dev>
References: <466404@nixpkgs.nixlore.dev> <466404.rc2573297118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466404#discussion_r2573300897
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    (lib.cmakeBool "HAVE_GLES2" false)
> +  ];
> +
> +  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications"
> +    mv uzdoom.app "$out/Applications/"

Good to know.
