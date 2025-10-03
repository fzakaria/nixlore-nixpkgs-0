From: "lasantosr" <lasantosr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intelli-shell: 0.2.7 -> 3.2.3
Date: Fri, 03 Oct 2025 16:51:14 +0000
Message-ID: <447785.rc2402632976@nixpkgs.nixlore.dev>
In-Reply-To: <447785.rc2402257046@nixpkgs.nixlore.dev>
References: <447785@nixpkgs.nixlore.dev> <447785.rc2402257046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447785#discussion_r2402632976
X-GitHub-Login: lasantosr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -41,7 +60,7 @@ rustPlatform.buildRustPackage rec {
>      description = "Like IntelliSense, but for shells";
>      homepage = "https://github.com/lasantosr/intelli-shell";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ iogamaster ];
> +    maintainers = with maintainers; [ lasantosr ];

He has just been removed from maintainers: https://github.com/NixOS/nixpkgs/commit/8b4804d90a000dc3d1ffa9e858ff00ff953c14fd

I added him back after your comment, but i'm removing him again since he's no longer a maintainer.
