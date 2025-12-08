From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Mon, 08 Dec 2025 19:17:26 +0000
Message-ID: <463497.rc2599828186@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2599828186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,127 +1,427 @@
> [...]
> +  googlebenchmark-src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "benchmark";
> +    rev = "v1.7.0";
> +    sha256 = "sha256-fQDktMUbVt8xerLmZT/v6mqnhQhji0Uf4hn6KnLFqfM=";
> +  };
> +
> +  re2-src = fetchFromGitHub {

This one immediately jumps to me: Why not use pkgs.re2 ?
