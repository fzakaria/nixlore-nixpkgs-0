From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm-gps-map:_patch_libsoup_2.4_=E2=86=92_3.0?=
Date: Wed, 30 Jul 2025 10:20:39 +0000
Message-ID: <429473.c3135696151@nixpkgs.nixlore.dev>
In-Reply-To: <429473@nixpkgs.nixlore.dev>
References: <429473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429473#issuecomment-3135696151
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though i am a little confused as to why this is happening:
```
$ cat /nix/store/n6r94zlh00s40yys0kqbw2jbm77sl9yd-osm-gps-map-1.2.0-dev/lib/pkgconfig/osmgpsmap-1.0.pc
prefix=/nix/store/88inpapcg7r22m87br6s8l4mfdi575hk-osm-gps-map-1.2.0
exec_prefix=${prefix}
libdir=/nix/store/88inpapcg7r22m87br6s8l4mfdi575hk-osm-gps-map-1.2.0/lib
includedir=/nix/store/n6r94zlh00s40yys0kqbw2jbm77sl9yd-osm-gps-map-1.2.0-dev/include

Name: osm-gps-map
Description: Moving map widget using openstreet map data
Version: 1.2.0
Requires: gtk+-3.0
Requires.private: libsoup-3.0
Libs: -L${libdir} -losmgpsmap-1.0
Cflags: -I${includedir}/osmgpsmap-1.0
```
it should be fine....
