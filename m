From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sun, 19 Apr 2026 11:43:19 +0000
Message-ID: <509216.rc3106761976@nixpkgs.nixlore.dev>
In-Reply-To: <509216.rc3104955486@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev> <509216.rc3104955486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#discussion_r3106761976
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
> @@ -13,18 +12,17 @@
>    openjpeg,
>    gumbo,
>    libjpeg,

> Note that graphite2, leptonica, and libpng are also suggested by the [installation instructions](https://github.com/let-def/texpresso/blob/main/INSTALL.md?rgh-link-date=2026-04-18T09%3A54%3A16Z), but these are pulled in from other dependencies.

Thanks for the note, I wonder how come we don't need to explicitly install them. As for the other deps, this is fixed now.
