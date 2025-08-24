From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Sun, 24 Aug 2025 15:09:09 +0000
Message-ID: <436500.rc2296697927@nixpkgs.nixlore.dev>
In-Reply-To: <436500.patch.c74e5ffb6526@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev> <436500.patch.c74e5ffb6526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500#discussion_r2296697927
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -23,8 +23,6 @@
>    torchWithRocm,
>    zlib,
>    cudaSupport ? config.cudaSupport,
> -  rocmSupport ? config.rocmSupport,

Do we need to accept this flag as a no-op for compat?
