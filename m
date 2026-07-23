From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: 2.3.0 -> 3.0.2
Date: Thu, 23 Jul 2026 19:31:24 +0000
Message-ID: <500446.rc3640842769@nixpkgs.nixlore.dev>
In-Reply-To: <500446.patch.cfc7a9a15891@nixpkgs.nixlore.dev>
References: <500446@nixpkgs.nixlore.dev> <500446.patch.cfc7a9a15891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500446#discussion_r3640842769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
> @@ -30,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      "-DZXING_BLACKBOX_TESTS=OFF"
>      "-DZXING_DEPENDENCIES=LOCAL"
> -    "-DZXING_EXAMPLES=OFF"
> +    "-DZXING_EXAMPLES=ON"

Is there a particular reason we really need the examples? It will increase the closure size of everything. I am going to prefer #534631, so if we want this, please open a new PR with it. Thanks!
