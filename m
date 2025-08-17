From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Sun, 17 Aug 2025 09:27:26 +0000
Message-ID: <433400.rc2280801635@nixpkgs.nixlore.dev>
In-Reply-To: <433400.rc2279533529@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev> <433400.rc2279533529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#discussion_r2280801635
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "h2o";
> -  version = "2.3.0.20250717";
> +  version = "2.3.0.20250814";

Have we considered that the contributing guidelines might have overlooked situations like this or its choice of words (was the word choice even selected by a native speaker)? “Unstable version” means something different to mean than what I feel like it is prescribing. The Contributing Guide says [“it’s Moops”](https://www.youtube.com/watch?v=f0uYJjDHeDU), so the answer is “Moops”.
