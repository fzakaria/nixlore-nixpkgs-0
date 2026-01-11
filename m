From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.9.1 -> 0.9.2, fix build on gcc15+
Date: Sun, 11 Jan 2026 09:37:30 +0000
Message-ID: <477825.rc2679384710@nixpkgs.nixlore.dev>
In-Reply-To: <477825.patch.048084918b37@nixpkgs.nixlore.dev>
References: <477825@nixpkgs.nixlore.dev> <477825.patch.048084918b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477825#discussion_r2679384710
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
> @@ -113,6 +113,10 @@ stdenv.mkDerivation {
>      ]
>    );
>  
> +  patches = [
> +    ./fix-fiddle.patch

Please add a comment for why this patch is needed.
