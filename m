From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems, windows: Add MinGW tuple
Date: Fri, 01 Aug 2025 19:35:10 +0000
Message-ID: <430184.rc2248735028@nixpkgs.nixlore.dev>
In-Reply-To: <430184.rc2248713716@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev> <430184.rc2248713716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184#discussion_r2248735028
X-GitHub-Login: RossSmyth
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

Since we don't support MinGW, or windows at all yet, that seems fine.
