From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrizer: add version.txt
Date: Fri, 21 Aug 2026 12:05:19 +0000
Message-ID: <554145.rc3830019594@nixpkgs.nixlore.dev>
In-Reply-To: <554145.patch.f237f2bf8432@nixpkgs.nixlore.dev>
References: <554145@nixpkgs.nixlore.dev> <554145.patch.f237f2bf8432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554145#discussion_r3830019594
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
> @@ -54,6 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    postInstall = ''
>      mkdir -p $out/lib/xrizer/$platformPath
>      mv "$out/lib/libxrizer.so" "$out/lib/xrizer/$platformPath/vrclient.so"
> +    touch $out/lib/xrizer/bin/version.txt

I think `bin/` isn't correct here. While the upstream release contains a bin folder, ours doesn't at all :O
