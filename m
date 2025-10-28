From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdb: 3.2.0 -> 3.2.0-unstable-2025-10-17
Date: Tue, 28 Oct 2025 19:08:15 +0000
Message-ID: <456519.rc2470746808@nixpkgs.nixlore.dev>
In-Reply-To: <456519.rc2470725478@nixpkgs.nixlore.dev>
References: <456519@nixpkgs.nixlore.dev> <456519.rc2470725478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456519#discussion_r2470746808
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
> @@ -13,28 +12,17 @@
> [...]
>    pname = "kdb";
> -  version = "3.2.0";
> +  version = "3.2.0-unstable-2025-10-17";
>  
> -  src = fetchurl {
> -    url = "mirror://kde/stable/kdb/src/kdb-${version}.tar.xz";
> -    sha256 = "0s909x34a56n3xwhqz27irl2gbzidax0685w2kf34f0liny872cg";
> +  src = fetchFromGitHub {

I used it because we already fetched the patches from it and we seem to mainly use GitHub infrastructure but if preferred we can change to that instead of the mirror.
