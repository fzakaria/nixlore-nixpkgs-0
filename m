From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Sun, 26 Jul 2026 15:45:28 +0000
Message-ID: <541022.rc3652847460@nixpkgs.nixlore.dev>
In-Reply-To: <541022.rc3616019370@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.rc3616019370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3652847460
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -1,31 +1,44 @@
> [...]
> +  stdenv,
>    fetchFromGitLab,
>    python3Packages,
>    fetchPypi,
>    apksigner,
> +  gradlew-fdroid,
>    installShellFiles,
> +  withLibvirt ? true,

Works for me. :)
