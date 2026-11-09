From: "indium114" <indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synchrony: fix by updating fetcherVersion from 3 -> 5
Date: Mon, 09 Nov 2026 04:39:41 +0000
Message-ID: <585095.rc4509486541@nixpkgs.nixlore.dev>
In-Reply-To: <585095.rc4508465110@nixpkgs.nixlore.dev>
References: <585095@nixpkgs.nixlore.dev> <585095.rc4508465110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585095#discussion_r4509486541
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synchrony/package.nix b/pkgs/by-name/sy/synchrony/package.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_11;
> -    fetcherVersion = 3;
> +    fetcherVersion = 5;
>      hash = "sha256-geA40z7KH4kluCgz1EmmYqeGkBjEXgmrUDsUewpD7Xc=";

Fixed it now
