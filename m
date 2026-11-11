From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: fetch patches from code.ffmpeg.org
Date: Wed, 11 Nov 2026 21:10:28 +0000
Message-ID: <586893.rc4543233031@nixpkgs.nixlore.dev>
In-Reply-To: <586893.rc4543223423@nixpkgs.nixlore.dev>
References: <586893@nixpkgs.nixlore.dev> <586893.rc4543223423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586893#discussion_r4543233031
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -478,22 +478,22 @@ stdenv.mkDerivation (
>        ++ optionals (lib.versionAtLeast version "7.0" && lib.versionOlder version "7.1.4") [
>          (fetchpatch2 {

Ah cool, I didn't realize that. I'll go ahead and do that
