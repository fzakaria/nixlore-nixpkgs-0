From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyquaternion: fix build
Date: Sun, 10 May 2026 21:10:08 +0000
Message-ID: <517058.rc3215527001@nixpkgs.nixlore.dev>
In-Reply-To: <517058.rc3215098199@nixpkgs.nixlore.dev>
References: <517058@nixpkgs.nixlore.dev> <517058.rc3215098199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517058#discussion_r3215527001
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyquaternion/default.nix b/pkgs/development/python-modules/pyquaternion/default.nix
> @@ -21,6 +21,9 @@ buildPythonPackage rec {
>  
>    patches = [
>      ./numpy2-repr.patch
> +    # patch tests for numpy v2.5 behaviour
> +    # https://numpy.org/devdocs/release/2.4.0-notes.html#raise-typeerror-on-attempt-to-convert-array-with-ndim-0-to-scalar

:sweat_smile:
