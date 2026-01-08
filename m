From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programmer-calculator: 3.0 -> 3.0-unstable-2025-11-06
Date: Thu, 08 Jan 2026 20:46:22 +0000
Message-ID: <477421.rc2673844483@nixpkgs.nixlore.dev>
In-Reply-To: <477421.patch.e2de0ecbfff1@nixpkgs.nixlore.dev>
References: <477421@nixpkgs.nixlore.dev> <477421.patch.e2de0ecbfff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477421#discussion_r2673844483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/programmer-calculator/package.nix b/pkgs/by-name/pr/programmer-calculator/package.nix
> @@ -12,15 +12,15 @@ gccStdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "alt-romes";
>      repo = "programmer-calculator";
> -    rev = "v${version}";
> -    sha256 = "sha256-9mv8Jac6j3fKWLLCu1Bd/T5dbegUB8rRgsj9MaQhFDw=";
> +    rev = "153272c50b2491ddf25dfbfcf228a08a3b3ace69";

version must be adjusted, too.
