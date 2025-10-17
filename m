From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianobooster: fix CMake 4 build
Date: Fri, 17 Oct 2025 14:49:28 +0000
Message-ID: <452910.rc2440283009@nixpkgs.nixlore.dev>
In-Reply-To: <452910.patch.7c97ff04478b@nixpkgs.nixlore.dev>
References: <452910@nixpkgs.nixlore.dev> <452910.patch.7c97ff04478b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452910#discussion_r2440283009
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pianobooster/package.nix b/pkgs/by-name/pi/pianobooster/package.nix
> @@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

There is a pr open to fix this:
- https://github.com/pianobooster/PianoBooster/pull/349

Although upstream is not active (so it probably wont be merged), we should have use it and vendored the patch
