From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.axisregistry: point at Github release changelogs
Date: Sat, 10 Oct 2026 23:42:08 +0000
Message-ID: <514354.rc4239611727@nixpkgs.nixlore.dev>
In-Reply-To: <514354.rc3152798039@nixpkgs.nixlore.dev>
References: <514354@nixpkgs.nixlore.dev> <514354.rc3152798039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514354#discussion_r4239611727
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
> @@ -40,7 +40,6 @@ buildPythonPackage rec {
>    meta = {
>      description = "Google Fonts registry of OpenType variation axis tags";
>      homepage = "https://github.com/googlefonts/axisregistry";
> -    changelog = "https://github.com/googlefonts/axisregistry/blob/v${version}/CHANGELOG.md";

There are decent changelogs now: https://github.com/googlefonts/axisregistry/releases/tag/v0.4.20
