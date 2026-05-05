From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.multiscale-spatial-image: fix build
Date: Tue, 05 May 2026 01:05:48 +0000
Message-ID: <516443.rc3185432840@nixpkgs.nixlore.dev>
In-Reply-To: <516443.rc3183820035@nixpkgs.nixlore.dev>
References: <516443@nixpkgs.nixlore.dev> <516443.rc3183820035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516443#discussion_r3185432840
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multiscale-spatial-image/default.nix b/pkgs/development/python-modules/multiscale-spatial-image/default.nix
> @@ -49,20 +56,9 @@ buildPythonPackage rec {
>      #itk = [
>      #  itk-filtering # not in nixpkgs yet
>      #];
> -    test = [

Tests are disabled completely. I didn't check if the optional deps are pulled in by another consumer. You can call this an opinionated change. You are the maintainer and if you want them back then I will revert the removal.
