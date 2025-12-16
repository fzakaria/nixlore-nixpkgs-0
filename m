From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Tue, 16 Dec 2025 19:01:03 +0000
Message-ID: <470112.c3661964579@nixpkgs.nixlore.dev>
In-Reply-To: <470112@nixpkgs.nixlore.dev>
References: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112#issuecomment-3661964579
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get two outputs with different hashes, and compare them. One of the times I ran it there were several submodules missing relative to the other time, but not all submodules were missing.

Presumably this is related to the connectivity issues, but it is strange that sometimes the issues cause the build to fail, and other times the contents are just missing from the output but the build succeeds.

Hash with more submodules: `sha256-YG+GF6En1r8AYoIj7E5hqPcmXidMmO0ZKVx/YC5w55I=`
Hash with fewer submodules: `sha256-chHZ4kYrMqx5a3ECpAAEPFULjgOujBapOntQ/CPZyaY=`

Missing submodules:
- `bcg729`
- `bcmatroska2`
- `external/bv16-floatingpoint`
- `external/decaf`
- `external/ffmpeg`
- `external/jsoncpp`
- `external/libjpeg-turbo`
- `external/liboqs`
- `external/libvpx`
- `external/libyuv`
- `external/mbedtls`
- `external/opencore-amr`
- `external/openldap`
- `external/opus`
- `external/soci`
- `external/speex`
- `external/sqlite3`
- `external/srtp`
- `external/vo-amrwbenc`
- `external/xerces-c`
- `external/zlib`
- `external/zxing-cpp`
