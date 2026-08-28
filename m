From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: remove some superfluous definitions of CMAKE_BUILD_TYPE (just the trivial CMAKE_BUILD_TYPE=Release case)
Date: Fri, 28 Aug 2026 19:08:03 +0000
Message-ID: <557230.rc3883313505@nixpkgs.nixlore.dev>
In-Reply-To: <557230.rc3883220842@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev> <557230.rc3883220842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230#discussion_r3883313505
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
> @@ -67,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
>      "-G Ninja"

Looks like there are a few others that do this: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2F-G+ninja%2F+cmakeFlags&type=code
