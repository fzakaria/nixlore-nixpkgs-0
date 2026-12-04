From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] libz: drop
Date: Fri, 04 Dec 2026 00:43:33 +0000
Message-ID: <597089.rc4793666243@nixpkgs.nixlore.dev>
In-Reply-To: <597089.rc4791520545@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev> <597089.rc4791520545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089#discussion_r4793666243
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bazel/package.nix b/pkgs/by-name/ca/cargo-bazel/package.nix
> @@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-KWcxZxzDbiBfBpr37M6HoqHMCYXq6sTVxU9KR3PIiJc=";
>    };
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin libz;
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin zlib;

I'm just going to leave that for a follow-up.
