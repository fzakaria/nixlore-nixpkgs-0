From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] xeus-cpp: init at 0.10.0
Date: Tue, 01 Sep 2026 11:15:52 +0000
Message-ID: <558639.rc3903540910@nixpkgs.nixlore.dev>
In-Reply-To: <558639.patch.009ee9577d6f@nixpkgs.nixlore.dev>
References: <558639@nixpkgs.nixlore.dev> <558639.patch.009ee9577d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558639#discussion_r3903540910
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpp-interop/package.nix b/pkgs/by-name/cp/cpp-interop/package.nix
> @@ -0,0 +1,192 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  python3,
> +  llvmPackages_21,
> +  cling,

Just a quick question, is cling being labelled here a dependency even if you want the clang-repl backend?
