From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Sun, 13 Sep 2026 20:22:18 +0000
Message-ID: <528328.rc4000776505@nixpkgs.nixlore.dev>
In-Reply-To: <528328.rc3650978721@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev> <528328.rc3650978721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#discussion_r4000776505
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
> @@ -48,7 +45,7 @@ in
>  
>  buildPythonPackage {
>    pname = "steamworkspy";

There is already a `steamworks`, yes, but this is `python3Packages.steamworkspy` (or, once renamed, `python3Packages.steamworks`). These two attributes do not conflicts with each other.

"steamworks" is how the built python wheel identifies itself even on current nixpkgs master:

`steamworkspy> Successfully built steamworks-2.0.0-py3-none-any.whl`

Please adjust the `pname` and attribute name to `steamworks`, so this becomes `python3Packages.steamworks`.
