From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Sun, 24 May 2026 19:48:27 +0000
Message-ID: <523139.rc3295211622@nixpkgs.nixlore.dev>
In-Reply-To: <523139.r4353300216@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.r4353300216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295211622
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
> @@ -22,10 +23,9 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "mvfst";
> -  version = "2026.01.19.00";
> +  version = "2026.05.18.00";
>  
>    outputs = [
> -    "bin"

Were the binaries removed?
