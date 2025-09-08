From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: 0.3.0-beta.1 -> 0.4.0-beta.1, matrix-hookshot: 7.0.0 -> 7.1.0
Date: Mon, 08 Sep 2025 10:52:38 +0000
Message-ID: <440406.rc2329878929@nixpkgs.nixlore.dev>
In-Reply-To: <440406.rc2328792855@nixpkgs.nixlore.dev>
References: <440406@nixpkgs.nixlore.dev> <440406.rc2328792855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440406#discussion_r2329878929
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix b/pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix
> @@ -12,18 +12,18 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "matrix-sdk-crypto-nodejs";
> -  version = "0.3.0-beta.1-unstable-2025-02-11";
> +  version = "0.4.0-beta.1-unstable-2025-09-06";

I assumed that since it's official an "beta" release by upstream, we mark it unstable here. Or does that only apply if it's ahead of the specified version tag?
