From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_akkoma:_3.15.2_=E2=86=92_3.17.0?=
Date: Thu, 18 Dec 2025 10:33:52 +0000
Message-ID: <469295.rc2630479654@nixpkgs.nixlore.dev>
In-Reply-To: <469295.rc2630448198@nixpkgs.nixlore.dev>
References: <469295@nixpkgs.nixlore.dev> <469295.rc2630448198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469295#discussion_r2630479654
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akkoma-fe/package.nix b/pkgs/by-name/ak/akkoma-fe/package.nix
> @@ -15,25 +15,28 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "akkoma-fe";
> -  version = "3.15.0";
> +  version = "3.12.0";

> Should we maybe cherry-pick that instead?

since the "stable" branch received a "Merge develop" one week ago, around the time of the 3.17.0 release, I think we're intended to use that, and the tagging is just a bit chaotic
