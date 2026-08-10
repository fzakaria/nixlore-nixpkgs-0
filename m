From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Mon, 10 Aug 2026 20:16:32 +0000
Message-ID: <549066.rc3753032896@nixpkgs.nixlore.dev>
In-Reply-To: <549066.patch.ffb4cf8a1a8b@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev> <549066.patch.ffb4cf8a1a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066#discussion_r3753032896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
> @@ -72,12 +86,12 @@ let
>  
>    manifest = fetchurl {
>      url = "https://github.com/sparrowwallet/${pname}/releases/download/${version}/${pname}-${version}-manifest.txt";

Can we replace the pname substitution with a plain string? That is an anti pattern now.
