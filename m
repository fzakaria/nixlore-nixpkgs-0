From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems, windows: Add MinGW tuple
Date: Fri, 01 Aug 2025 20:35:11 +0000
Message-ID: <430184.rc2248825006@nixpkgs.nixlore.dev>
In-Reply-To: <430184.rc2248713716@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev> <430184.rc2248713716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184#discussion_r2248825006
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -108,6 +108,9 @@ let
>      "aarch64-windows"
>      "x86_64-windows"
>      "i686-windows"
> +    "x86_64-mingw"
> +    "i686-mingw"
> +    "aarch64-mingw"

@alyssais See https://github.com/NixOS/nix/pull/13520, we noticed more recently, fixed it (in two PRs), and did a bunch of backports.
