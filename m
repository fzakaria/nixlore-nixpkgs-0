From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.axisregistry: point at Github release changelogs
Date: Sun, 11 Oct 2026 00:24:42 +0000
Message-ID: <514354.rc4239709912@nixpkgs.nixlore.dev>
In-Reply-To: <514354.rc3152798039@nixpkgs.nixlore.dev>
References: <514354@nixpkgs.nixlore.dev> <514354.rc3152798039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514354#discussion_r4239709912
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
> @@ -40,7 +40,6 @@ buildPythonPackage rec {
>    meta = {
>      description = "Google Fonts registry of OpenType variation axis tags";
>      homepage = "https://github.com/googlefonts/axisregistry";
> -    changelog = "https://github.com/googlefonts/axisregistry/blob/v${version}/CHANGELOG.md";

Good to know, thanks. I'll update this PR as suggested.
