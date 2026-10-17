From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium-manager: enable structuredAttrs
Date: Sat, 17 Oct 2026 15:13:49 +0000
Message-ID: <573818.c6235564016@nixpkgs.nixlore.dev>
In-Reply-To: <573818@nixpkgs.nixlore.dev>
References: <573818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573818#issuecomment-6235564016
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a build error even before this PR:

```
  thread 'main' (1259) panicked at /build/selenium-manager-4.40.0-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can't probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.
```
so I cannot verify the CA hash.
