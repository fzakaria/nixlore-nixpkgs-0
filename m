From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Sun, 15 Nov 2026 15:22:42 +0000
Message-ID: <587727.rc4578984914@nixpkgs.nixlore.dev>
In-Reply-To: <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev> <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#discussion_r4578984914
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-desktop/package.nix b/pkgs/by-name/mo/morphe-desktop/package.nix

```suggestion
    fontconfig
    libGL
```
We don't need any of the deleted ones. ${jre}/lib/openjdk/lib produces …/lib/openjdk/lib/lib, which doesn't exist, and stdenv.cc.cc.lib and all the other deleted ones are pulled in by JRE at runtime.
