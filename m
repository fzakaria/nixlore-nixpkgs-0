From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg-tool: 2025-12-16 -> 2026-07-27, vcpkg: 2026.06.24 -> 2026.07.29
Date: Thu, 20 Aug 2026 17:02:47 +0000
Message-ID: <552097.rc3823673123@nixpkgs.nixlore.dev>
In-Reply-To: <552097.rc3823275827@nixpkgs.nixlore.dev>
References: <552097@nixpkgs.nixlore.dev> <552097.rc3823275827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552097#discussion_r3823673123
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -40,17 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      cmakerc
> +    curl

There is a change somewhere in the changelog I found where they started using libcurl for requests from the tool itself. It probably still needs to be wrapped in the `$PATH` for vcpkg buildscripts to use though.
