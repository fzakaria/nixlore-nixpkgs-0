From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] raylib: 5.5 -> 5.5-unstable-2026-01-20
Date: Fri, 23 Jan 2026 12:32:03 +0000
Message-ID: <483022.rc2721018036@nixpkgs.nixlore.dev>
In-Reply-To: <483022.rc2720913804@nixpkgs.nixlore.dev>
References: <483022@nixpkgs.nixlore.dev> <483022.rc2720913804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483022#discussion_r2721018036
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
> @@ -36,14 +36,14 @@ lib.checkListOfEnum "${pname}: platform"
>      stdenv.mkDerivation (finalAttrs: {
>        __structuredAttrs = true;
>  
> -      inherit pname;
> -      version = "5.5";
> +      pname = "raylib";

I didn't think much of this at the time, but perhaps you're right.
