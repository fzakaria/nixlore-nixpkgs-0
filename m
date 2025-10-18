From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydrus: 631 -> 643, add maintainer KunyaKud
Date: Sat, 18 Oct 2025 22:03:44 +0000
Message-ID: <453324.rc2442628766@nixpkgs.nixlore.dev>
In-Reply-To: <453324.patch.389c253df1d9@nixpkgs.nixlore.dev>
References: <453324@nixpkgs.nixlore.dev> <453324.patch.389c253df1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453324#discussion_r2442628766
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix

```suggestion
    hash = lib.fakeHash;
```
Make sure to update hash for new version, and check if any other changes are needed:
https://github.com/hydrusnetwork/hydrus/compare/v631...v643
