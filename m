From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.6.0 -> 24.7.0
Date: Wed, 27 Aug 2025 21:36:44 +0000
Message-ID: <437681.rc2305347560@nixpkgs.nixlore.dev>
In-Reply-To: <437681.patch.a546a8e027ff@nixpkgs.nixlore.dev>
References: <437681@nixpkgs.nixlore.dev> <437681.patch.a546a8e027ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437681#discussion_r2305347560
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
> @@ -47,7 +47,6 @@ buildNodejs {
>      ++ [
>        ./configure-armv6-vfpv2.patch
>        ./disable-darwin-v8-system-instrumentation-node19.patch
> -      ./bypass-darwin-xcrun-node16.patch

I'm trying a cleaner approach in https://github.com/NixOS/nixpkgs/pull/434742, I'll update it once this one has landed
