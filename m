From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nanobind: 2.9.2 -> 2.10.1
Date: Sat, 13 Dec 2025 14:36:53 +0000
Message-ID: <469291.rc2616342212@nixpkgs.nixlore.dev>
In-Reply-To: <469291.patch.b738f9d01619@nixpkgs.nixlore.dev>
References: <469291@nixpkgs.nixlore.dev> <469291.patch.b738f9d01619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469291#discussion_r2616342212
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix

```suggestion
  patches = [
    # <comment explaining why this patch is needed and what it does>
    ./fix-cmake-python-version.patch
  ];
```
