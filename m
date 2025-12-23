From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusbsio: 2.1.11 -> 2.2.0
Date: Tue, 23 Dec 2025 02:19:40 +0000
Message-ID: <472993.c3684806425@nixpkgs.nixlore.dev>
In-Reply-To: <472993@nixpkgs.nixlore.dev>
References: <472993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472993#issuecomment-3684806425
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472993
- Attribute: `libusbsio`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).libusbsio.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/y4vsvj708xyqwmchhzfhical4b1l35f2-source.drv
building '/nix/store/y4vsvj708xyqwmchhzfhical4b1l35f2-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://www.nxp.com/downloads/en/libraries/libusbsio-Host-library.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100  2322k 100  2322k   0     0  3101k     0  --:--:-- --:--:-- --:--:--  3100k
source> unpacking source archive /build/libusbsio-Host-library.zip

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).libusbsio'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
libusbsio>    creating: libusbsio-2.2.0-src/bin/x64/
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/libusbsio.dll
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/libusbsio.dll.lib
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/libusbsio.lib
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/testApp.exe
libusbsio>    creating: libusbsio-2.2.0-src/bin/x64/v11/
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/v11/libusbsio.dll.lib
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/v11/libusbsio.lib
libusbsio>    creating: libusbsio-2.2.0-src/bin/x64/v12/
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/v12/libusbsio.dll.lib
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/v12/libusbsio.lib
libusbsio>    creating: libusbsio-2.2.0-src/bin/x64/v14/
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/v14/libusbsio.dll.lib
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/v14/libusbsio.lib
libusbsio>    creating: libusbsio-2.2.0-src/bin/x64/v14x/
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/v14x/libusbsio.dll.lib
libusbsio>   inflating: libusbsio-2.2.0-src/bin/x64/v14x/libusbsio.lib
libusbsio>    creating: libusbsio-2.2.0-src/docs/
libusbsio>   inflating: libusbsio-2.2.0-src/docs/LIBUSBSIOUG.pdf
libusbsio>    creating: libusbsio-2.2.0-src/include/
libusbsio>   inflating: libusbsio-2.2.0-src/include/lpcusbsio.h
libusbsio>   inflating: libusbsio-2.2.0-src/include/lpcusbsio_protocol.h
libusbsio>   inflating: libusbsio-2.2.0-src/INFO.md
libusbsio>    creating: libusbsio-2.2.0-src/license/
libusbsio>   inflating: libusbsio-2.2.0-src/license/BSD-3-clause.txt
libusbsio>   inflating: libusbsio-2.2.0-src/license/LICENSE-hidapi-bsd.txt
libusbsio>   inflating: libusbsio-2.2.0-src/license/SBOM-libusbsio-2.2.0.spdx.json
libusbsio>   inflating: libusbsio-2.2.0-src/LICENSE.txt
libusbsio>   inflating: libusbsio-2.2.0-src/makefile
libusbsio>    creating: libusbsio-2.2.0-src/python/
libusbsio>    creating: libusbsio-2.2.0-src/python/dist/
libusbsio>   inflating: libusbsio-2.2.0-src/python/dist/libusbsio-2.2.0-py3-none-any.whl
libusbsio>    creating: libusbsio-2.2.0-src/python/examples/
libusbsio>   inflating: libusbsio-2.2.0-src/python/examples/hid.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/examples/i2c.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/examples/ports.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/examples/spi.py
libusbsio>    creating: libusbsio-2.2.0-src/python/libusbsio/
libusbsio>   inflating: libusbsio-2.2.0-src/python/libusbsio/libusbsio.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/libusbsio/__init__.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/libusbsio/__main__.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/README.md
libusbsio>    creating: libusbsio-2.2.0-src/python/test/
libusbsio>   inflating: libusbsio-2.2.0-src/python/test/test_00_lib.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/test/test_10_spi.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/test/test_20_i2c.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/test/test_30_gpio.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/test/test_base.py
libusbsio>   inflating: libusbsio-2.2.0-src/python/test/__init__.py
libusbsio>    creating: libusbsio-2.2.0-src/src/
libusbsio>    creating: libusbsio-2.2.0-src/src/hid_api/
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/AUTHORS.txt
libusbsio>    creating: libusbsio-2.2.0-src/src/hid_api/hidapi/
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/hidapi/hidapi.h
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/LICENSE-bsd.txt
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/LICENSE-gpl3.txt
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/LICENSE-orig.txt
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/LICENSE.txt
libusbsio>    creating: libusbsio-2.2.0-src/src/hid_api/linux/
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/linux/hid.c
libusbsio>    creating: libusbsio-2.2.0-src/src/hid_api/mac/
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/mac/hid.c
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/ORIGIN.url
libusbsio>    creating: libusbsio-2.2.0-src/src/hid_api/windows/
libusbsio>   inflating: libusbsio-2.2.0-src/src/hid_api/windows/hid.c
libusbsio>   inflating: libusbsio-2.2.0-src/src/libusbsio.rc
libusbsio>   inflating: libusbsio-2.2.0-src/src/lpcusbsio.c
libusbsio>   inflating: libusbsio-2.2.0-src/src/resource.h
libusbsio>    creating: libusbsio-2.2.0-src/test/
libusbsio>    creating: libusbsio-2.2.0-src/test/testapp/
libusbsio>   inflating: libusbsio-2.2.0-src/test/testapp/makefile
libusbsio>   inflating: libusbsio-2.2.0-src/test/testapp/readme.txt
libusbsio>   inflating: libusbsio-2.2.0-src/test/testapp/testapp.c
libusbsio>   inflating: libusbsio-2.2.0-src/test/testapp/test_gpio.c
libusbsio>   inflating: libusbsio-2.2.0-src/test/testapp/test_i2c.c
libusbsio>   inflating: libusbsio-2.2.0-src/test/testapp/test_spi.c
libusbsio>    creating: libusbsio-2.2.0-src/test/testapp/vsproj/
libusbsio>   inflating: libusbsio-2.2.0-src/test/testapp/vsproj/testApp.vcxproj
libusbsio>   inflating: libusbsio-2.2.0-src/test/testapp/vsproj/testApp.vcxproj.filters
libusbsio>    creating: libusbsio-2.2.0-src/vsproj/
libusbsio>   inflating: libusbsio-2.2.0-src/vsproj/libusbsio.sln
libusbsio>   inflating: libusbsio-2.2.0-src/vsproj/libusbsio.vcxproj
libusbsio> setting SOURCE_DATE_EPOCH to timestamp 1762422566 of file "libusbsio-2.2.0-src/vsproj/libusbsio.vcxproj"
libusbsio> Running phase: patchPhase
libusbsio> Running phase: updateAutotoolsGnuConfigScriptsPhase
libusbsio> Running phase: configurePhase
libusbsio> no configure script, doing nothing
libusbsio> Running phase: buildPhase
libusbsio> build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=cc BINDIR=
libusbsio> cc -o obj/release/lpcusbsio.o -Iinclude -Isrc/hid_api/hidapi -fPIC -Wall -c -O3 -DNDEBUG src/lpcusbsio.c
libusbsio> cc -o obj/release/hid.o -Iinclude -Isrc/hid_api/hidapi -fPIC -Wall -c -O3 -DNDEBUG src/hid_api/linux/hid.c
libusbsio> ar -rcs bin//libusbsio.a obj/release/lpcusbsio.o obj/release/hid.o
libusbsio> cc -o bin//libusbsio.so -shared obj/release/lpcusbsio.o obj/release/hid.o `pkg-config libusb-1.0 libudev --libs`
libusbsio> Running phase: installPhase
libusbsio> Running phase: fixupPhase
libusbsio> shrinking RPATHs of ELF executables and libraries in /nix/store/2hsvc472ah80w5br0zc4cjingnr0f085-libusbsio-2.2.0
libusbsio> shrinking /nix/store/2hsvc472ah80w5br0zc4cjingnr0f085-libusbsio-2.2.0/lib/libusbsio.so
libusbsio> checking for references to /build/ in /nix/store/2hsvc472ah80w5br0zc4cjingnr0f085-libusbsio-2.2.0...
libusbsio> patching script interpreter paths in /nix/store/2hsvc472ah80w5br0zc4cjingnr0f085-libusbsio-2.2.0
libusbsio> stripping (with command strip and flags -S -p) in  /nix/store/2hsvc472ah80w5br0zc4cjingnr0f085-libusbsio-2.2.0/lib
```
