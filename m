From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glabels-qt: 0-unstable-2025-12-03 -> 3.99-unstable-2026-05-24 (and add qrencode)
Date: Fri, 18 Sep 2026 22:15:01 +0000
Message-ID: <555360.rc4051099175@nixpkgs.nixlore.dev>
In-Reply-To: <555360.rc4047197683@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev> <555360.rc4047197683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360#discussion_r4051099175
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
> @@ -4,23 +4,31 @@
> [...]
>    qt6,
> +  qrencode,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "glabels-qt";
> -  version = "unstable-2025-12-03";
> +  version = "3.99-unstable-2026-05-23";

Yeah, I'll try to fix that later, could you answer what you think of https://github.com/NixOS/nixpkgs/pull/555360#discussion_r3991270322, since if it isn't (since the other releases seem to also have that number), I'd revert the change I did in the last update instead.
