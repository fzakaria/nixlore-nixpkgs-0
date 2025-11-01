From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 18:20:14 +0000
Message-ID: <455919.rc2483827868@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2483827868
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -27,6 +31,21 @@ stdenv.mkDerivation rec {
>      hash = "sha256-4b0H3ZioiXFc4KCeQReobwQZJBl6Ep2/8JlRIwvq/hQ=";
>    };
>  
> +  patches = [
> +    ./clap-option.diff

Then please use `fetchpatch` with the [merge commit](https://github.com/surge-synthesizer/surge/commit/7bc191a67a3fb1f96adca7d9dacdb36ddd2b829f), and add a comment explaining the patch, and linking to the PR.
