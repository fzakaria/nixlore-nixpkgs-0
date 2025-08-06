From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: 3.8.1 -> 3.9.0; python3Packages.botan3: init at 3.9.0
Date: Wed, 06 Aug 2025 19:04:28 +0000
Message-ID: <431175.rc2258031371@nixpkgs.nixlore.dev>
In-Reply-To: <431175.patch.1a4f70d6a633@nixpkgs.nixlore.dev>
References: <431175@nixpkgs.nixlore.dev> <431175.patch.1a4f70d6a633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431175#discussion_r2258031371
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
> @@ -12,6 +12,7 @@
>    esdm,
>    tpm2-tss,
>    static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
> +  windows,

I don't love the windows hackery, but oh well, if you want to maintain it, I can live with it.

However, you still need to change the meta.platforms as it currently declares botan to only run on Linux.
