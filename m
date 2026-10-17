From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitm-cache: enable structuredAttrs
Date: Sat, 17 Oct 2026 16:29:29 +0000
Message-ID: <575077.r5558779343@nixpkgs.nixlore.dev>
In-Reply-To: <575077@nixpkgs.nixlore.dev>
References: <575077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575077#pullrequestreview-5558779343
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build error before applying this PR:
```
  thread 'main' (1045) panicked at /build/mitm-cache-0.1.2-vendor/source-registry-0/zstd-sys-2.0.11+zstd.1.5.6/build.rs:47:10:
  Can't probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.
```

I assume this is also fallout of https://github.com/NixOS/nixpkgs/pull/537108 

Verified that the CA hash of the output doesn't change with this PR applied to master.

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
