From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.i3-py: migrate to pyproject, use finalAttrs, use hash attribute
Date: Sun, 19 Jul 2026 11:33:53 +0000
Message-ID: <543172.rc3610466957@nixpkgs.nixlore.dev>
In-Reply-To: <543172.patch.a731817eef50@nixpkgs.nixlore.dev>
References: <543172@nixpkgs.nixlore.dev> <543172.patch.a731817eef50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543172#discussion_r3610466957
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3-py/default.nix b/pkgs/development/python-modules/i3-py/default.nix

```
nix hash convert --to sri --hash-algo sha256  "5776e7a4ba0bab26709da604f4e648c5814385fef34010723db3da0d41b0dbcc"
```
```suggestion
    hash = "sha256-V3bnpLoLqyZwnaYE9OZIxYFDhf7zQBByPbPaDUGw28w=";
```
