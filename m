From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.axisregistry: point at Github release changelogs
Date: Tue, 28 Apr 2026 10:21:29 +0000
Message-ID: <514354.rc3153274212@nixpkgs.nixlore.dev>
In-Reply-To: <514354.rc3152798039@nixpkgs.nixlore.dev>
References: <514354@nixpkgs.nixlore.dev> <514354.rc3152798039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514354#discussion_r3153274212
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

Is there any point to this? The "changelogs" recorded in the most recent three tags are:

```
Fixes v0.4.15. Forgot to pull in changes
```

```
Changes since previous release:

- update publish-release.yml https://github.com/googlefonts/axisregistry/pull/198
```

```
changes since last time
```

Does not seem like upstream has any interest in writing out any meaningful changelogs.
