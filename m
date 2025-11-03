From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Mon, 03 Nov 2025 10:33:22 +0000
Message-ID: <455551.rc2486014572@nixpkgs.nixlore.dev>
In-Reply-To: <455551.patch.68ed260e1673@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.patch.68ed260e1673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2486014572
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nativefiledialog-extended/package.nix b/pkgs/by-name/na/nativefiledialog-extended/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    gtk3
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
> +    (lib.cmakeBool "nfd_ROOT_PROJECT" true)

Is this not `NFD_ROOT_PROJECT?
