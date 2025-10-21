From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ensemble-chorus: fix build with cmake4
Date: Tue, 21 Oct 2025 11:56:37 +0000
Message-ID: <454164.rc2447883395@nixpkgs.nixlore.dev>
In-Reply-To: <454164.rc2447837102@nixpkgs.nixlore.dev>
References: <454164@nixpkgs.nixlore.dev> <454164.rc2447837102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454164#discussion_r2447883395
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ensemble-chorus/package.nix b/pkgs/by-name/en/ensemble-chorus/package.nix
> @@ -31,6 +31,10 @@ stdenv.mkDerivation {
>      ./juice-cxx-packing-fix.diff
>    ];
>  
> +  cmakeFlags = [

I agree; that approach is better. Since I'm addressing hundreds of similar fixes, my initial assessment was that this package needed more work than actually needed doing that way. Thank you for clarifying! I have made the necessary changes.
