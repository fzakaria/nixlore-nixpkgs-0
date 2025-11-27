From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-bundle: unstable-2023-08-18 -> 0.9.0
Date: Thu, 27 Nov 2025 23:44:15 +0000
Message-ID: <465636.rc2570117589@nixpkgs.nixlore.dev>
In-Reply-To: <465636.rc2569251440@nixpkgs.nixlore.dev>
References: <465636@nixpkgs.nixlore.dev> <465636.rc2569251440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465636#discussion_r2570117589
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
> @@ -29,6 +30,7 @@ rustPlatform.buildRustPackage {
>    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
>      libxkbcommon
>      wayland
> +    openssl
>    ];

Thanks! Added it
