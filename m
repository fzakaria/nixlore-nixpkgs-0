From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcabber: fix compilation with GCC15 by correcting function prototypes
Date: Fri, 02 Jan 2026 22:20:44 +0000
Message-ID: <476382.rc2658478593@nixpkgs.nixlore.dev>
In-Reply-To: <476382.rc2658455808@nixpkgs.nixlore.dev>
References: <476382@nixpkgs.nixlore.dev> <476382.rc2658455808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476382#discussion_r2658478593
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcabber/package.nix b/pkgs/by-name/mc/mcabber/package.nix
> @@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
>        sha256 = "01bc23z0mva9l9jv587sq2r9w3diachgkmb9ad99hlzgj02fmq4v";
>        stripLen = 1;
>      })
> +    ./mcabber-prototypes.patch

can you rename the patch to something more descriptive? Maybe like `add-missing-arguments-to-function-prototypes.patch`
