From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anchor: 0.31.1 -> 0.32.1
Date: Thu, 22 Jan 2026 21:22:38 +0000
Message-ID: <464324.rc2718684199@nixpkgs.nixlore.dev>
In-Reply-To: <464324.patch.57931e167e4c@nixpkgs.nixlore.dev>
References: <464324@nixpkgs.nixlore.dev> <464324.patch.57931e167e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464324#discussion_r2718684199
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
> @@ -32,5 +45,6 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ Denommus ];
>      mainProgram = "anchor";
> +    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;

Can you put a comment here for why is it broken, perhaps include the main part of the error message you get?
