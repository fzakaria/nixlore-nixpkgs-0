From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.assay: fix for python 3.14; python3Packages.skyfield: 1.53 -> 1.54
Date: Wed, 21 Jan 2026 18:30:48 +0000
Message-ID: <482109.rc2713839899@nixpkgs.nixlore.dev>
In-Reply-To: <482109.patch.ac00c3044131@nixpkgs.nixlore.dev>
References: <482109@nixpkgs.nixlore.dev> <482109.patch.ac00c3044131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482109#discussion_r2713839899
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/assay/default.nix b/pkgs/development/python-modules/assay/default.nix

```suggestion
  pyproject = true;
```

Probably makes sense to migrate from `format = "setuptools";` to `pyproject = true;` while we're at it.

This will probably also require `build-system = [ setuptools ];`
