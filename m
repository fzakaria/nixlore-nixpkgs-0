From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm-gps-map:_patch_libsoup_2.4_=E2=86=92_3.0?=
Date: Wed, 30 Jul 2025 10:38:01 +0000
Message-ID: <429473.c3135749137@nixpkgs.nixlore.dev>
In-Reply-To: <429473@nixpkgs.nixlore.dev>
References: <429473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429473#issuecomment-3135749137
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah in the darktable build log it does say

```
Package libsoup-3.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsoup-3.0.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsoup-3.0', required by 'osmgpsmap-1.0', not found
Package libsoup-3.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsoup-3.0.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsoup-3.0', required by 'osmgpsmap-1.0', not found
Package libsoup-3.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsoup-3.0.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsoup-3.0', required by 'osmgpsmap-1.0', not found
Package libsoup-3.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsoup-3.0.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsoup-3.0', required by 'osmgpsmap-1.0', not found
```

at first, but further down it says

```
-- The following OPTIONAL packages have been found:
...
 * OSMGpsMap
...
```

and ends with the success message in my previous comment. Not sure what's going on there.
