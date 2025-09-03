From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_h2o:_2.3.0-rolling-2025-08-22_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2025-09-05?=
Date: Wed, 03 Sep 2025 14:59:21 +0000
Message-ID: <437033.rc2319263947@nixpkgs.nixlore.dev>
In-Reply-To: <437033.rc2317077192@nixpkgs.nixlore.dev>
References: <437033@nixpkgs.nixlore.dev> <437033.rc2317077192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437033#discussion_r2319263947
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "h2o";
> -  version = "2.3.0-rolling-2025-08-22";
> +  version = "2.3.0-rolling-2025-08-29";

I already had this discussion here about “rolling”: here <https://github.com/NixOS/nixpkgs/pull/433400> & here <https://discourse.nixos.org/t/unstable-stable-versioning-semantics-for-trunk-based-maintainence-mode-packages/68103/>

There aren’t updates every day; there hasn’t been since 2025-08-29 (it is 2025-09-03). The maintainer occasionally does short bursts of blocks where they will merge a few patches by day for 1–4 days on average—then there will be a drought of several days/weeks with no activity. I don’t really care what the non-human’s schedule is; if there are rolling updates, anyone could review & merge at any point.
