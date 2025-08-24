From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Sun, 24 Aug 2025 18:26:03 +0000
Message-ID: <436500.rc2296761754@nixpkgs.nixlore.dev>
In-Reply-To: <436500.rc2296697927@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev> <436500.rc2296697927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500#discussion_r2296761754
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -23,8 +23,6 @@
>    torchWithRocm,
>    zlib,
>    cudaSupport ? config.cudaSupport,
> -  rocmSupport ? config.rocmSupport,

I guess "1 release cycle" deprecation period is still a common courtesy, but otherwise no we don't?
