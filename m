From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm-gps-map:_patch_libsoup_2.4_=E2=86=92_3.0?=
Date: Wed, 30 Jul 2025 10:18:58 +0000
Message-ID: <429473.c3135691400@nixpkgs.nixlore.dev>
In-Reply-To: <429473@nixpkgs.nixlore.dev>
References: <429473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429473#issuecomment-3135691400
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An issue i have now spotted:
```
darktable> Package libsoup-3.0 was not found in the pkg-config search path.
darktable> Perhaps you should add the directory containing `libsoup-3.0.pc'
darktable> to the PKG_CONFIG_PATH environment variable
```

This suggests the patch to the package config file doesn't actually do anything, this is problematic as it means pkg-config things break
