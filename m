From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pysam: 0.22.1-unstable-2024-10-30 -> 0.23.3
Date: Sun, 31 Aug 2025 21:02:11 +0000
Message-ID: <438849.rc2312626691@nixpkgs.nixlore.dev>
In-Reply-To: <438849.patch.8500e52278ab@nixpkgs.nixlore.dev>
References: <438849@nixpkgs.nixlore.dev> <438849.patch.8500e52278ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438849#discussion_r2312626691
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -15,9 +15,9 @@
>    zlib,

```suggestion
  zlib,
  nix-update-script,
```
