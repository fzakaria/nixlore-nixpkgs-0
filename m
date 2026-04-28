From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.axisregistry: point at Github release changelogs
Date: Tue, 28 Apr 2026 09:01:59 +0000
Message-ID: <514354.rc3152798039@nixpkgs.nixlore.dev>
In-Reply-To: <514354.patch.710c6b402b93@nixpkgs.nixlore.dev>
References: <514354@nixpkgs.nixlore.dev> <514354.patch.710c6b402b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514354#discussion_r3152798039
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
> @@ -40,7 +40,6 @@ buildPythonPackage rec {
>    meta = {
>      description = "Google Fonts registry of OpenType variation axis tags";
>      homepage = "https://github.com/googlefonts/axisregistry";
> -    changelog = "https://github.com/googlefonts/axisregistry/blob/v${version}/CHANGELOG.md";

```bash
changelog = "https://github.com/googlefonts/axisregistry/releases/tag/v${version}";
```
