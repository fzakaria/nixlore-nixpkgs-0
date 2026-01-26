From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Mon, 26 Jan 2026 13:45:06 +0000
Message-ID: <483875.rc2727670001@nixpkgs.nixlore.dev>
In-Reply-To: <483875.patch.ba38bc4e0a5f@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev> <483875.patch.ba38bc4e0a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#discussion_r2727670001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
> @@ -28,8 +28,8 @@
>    gnused ? null,
>    coreutils ? null,

here too
