From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-learn: backport fix for HTML repr performance
Date: Sun, 06 Sep 2026 16:36:20 +0000
Message-ID: <559933.rc3944583446@nixpkgs.nixlore.dev>
In-Reply-To: <559933.patch.9ee3a0fe1f4b@nixpkgs.nixlore.dev>
References: <559933@nixpkgs.nixlore.dev> <559933.patch.9ee3a0fe1f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559933#discussion_r3944583446
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix

```suggestion
  # nilearn excludes scikit-learn 1.9.0 due to a sluggish HTML repr bug,
  # which is fixed by the patch applied to python3Packages.scikit-learn.
  pythonRelaxDeps = [
    "scikit-learn"
  ];
  dependencies = [
```
