From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: Apply patches to fix GUID parsing on big-endian
Date: Sat, 30 May 2026 17:56:16 +0000
Message-ID: <526004.rc3329098356@nixpkgs.nixlore.dev>
In-Reply-To: <526004.rc3329093752@nixpkgs.nixlore.dev>
References: <526004@nixpkgs.nixlore.dev> <526004.rc3329093752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526004#discussion_r3329098356
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -41,16 +43,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    strictDeps = true;
>    enableParallelBuilding = true;
>  
>    nativeBuildInputs = [
> +    # 0003-Add-LE-BE-GUID.patch touches automake file
> +    autoconf

Then could you please add that piece of info to the comment?
