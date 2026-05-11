From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Mon, 11 May 2026 09:54:05 +0000
Message-ID: <505103.rc3217864680@nixpkgs.nixlore.dev>
In-Reply-To: <505103.patch.83ace87bc75e@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev> <505103.patch.83ace87bc75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#discussion_r3217864680
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -185,10 +213,6 @@ in
>  
>              passthru = args.passthru or { } // {
>                inherit fetcherVersion;
> -              serve = callPackage ./serve.nix {

Even if no one or only a few people use it, I think it's part of our public API where breaking changes are restricted.
I think for now we should keep serve for older pnpm versions and throw for pnpm 11 or newer.
