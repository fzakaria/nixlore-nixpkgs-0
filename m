From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Wed, 29 Jul 2026 17:12:00 +0000
Message-ID: <537028.rc3676522766@nixpkgs.nixlore.dev>
In-Reply-To: <537028.patch.f990cb5abf24@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev> <537028.patch.f990cb5abf24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#discussion_r3676522766
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
> @@ -92,9 +93,9 @@
>  let

```suggestion
let
    stdenv = stdenvNoLibc;
```
was this ever discussed?
