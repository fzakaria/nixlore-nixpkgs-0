From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.davey package init 0.1.5
Date: Wed, 09 Sep 2026 04:32:29 +0000
Message-ID: <507646.rc3964670850@nixpkgs.nixlore.dev>
In-Reply-To: <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
References: <507646@nixpkgs.nixlore.dev> <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507646#discussion_r3964670850
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix

It's recommended for all newly added packages to set this
```suggestion
  pyproject = true;

  __structuredAttrs = true;

  src = fetchFromGitHub {
```
