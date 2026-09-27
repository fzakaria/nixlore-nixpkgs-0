From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fribidi: 1.0.16 -> 1.0.17, modernize, adopt
Date: Sun, 27 Sep 2026 08:35:54 +0000
Message-ID: <567373.rc4114667611@nixpkgs.nixlore.dev>
In-Reply-To: <567373.rc4114630777@nixpkgs.nixlore.dev>
References: <567373@nixpkgs.nixlore.dev> <567373.rc4114630777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567373#discussion_r4114667611
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix

Needed for cross:
```
gen.tab/meson.build:32:22: ERROR: No build machine compiler for 'gen.tab/gen-unicode-version.c'
```
