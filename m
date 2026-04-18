From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sat, 18 Apr 2026 09:54:16 +0000
Message-ID: <509216.rc3104964292@nixpkgs.nixlore.dev>
In-Reply-To: <509216.rc3104955486@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev> <509216.rc3104955486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#discussion_r3104964292
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
> @@ -13,18 +12,17 @@
>    openjpeg,
>    gumbo,
>    libjpeg,

Note that graphite2, leptonica, and libpng are also suggested by the [installation instructions](https://github.com/let-def/texpresso/blob/main/INSTALL.md), but these are pulled in from other dependencies.
