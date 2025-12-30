From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncmy: fix src hash
Date: Tue, 30 Dec 2025 21:00:59 +0000
Message-ID: <475410.c3700558394@nixpkgs.nixlore.dev>
In-Reply-To: <475410@nixpkgs.nixlore.dev>
References: <475410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475410#issuecomment-3700558394
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475410
- Attribute: `python3Packages.asyncmy`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; python3Packages.asyncmy.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/42fdnfl53rwbx439mvvqnca7fl8x1ymg-source.drv
building '/nix/store/42fdnfl53rwbx439mvvqnca7fl8x1ymg-source.drv'...
structuredAttrs is enabled

trying https://github.com/long2ice/asyncmy/archive/refs/tags/v0.2.10.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 138376 100 138376   0     0 139264     0  --:--:-- --:--:-- --:--:-- 514276
unpacking source archive /build/download.tar.gz
/nix/store/kpii58h0sc3aaril0lh6j79i0zpdab41-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.asyncmy'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-asyncmy> copying asyncmy/constants/FIELD_TYPE.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/constants
python3.13-asyncmy> copying asyncmy/constants/FLAG.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/constants
python3.13-asyncmy> copying asyncmy/constants/SERVER_STATUS.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/constants
python3.13-asyncmy> copying asyncmy/constants/__init__.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/constants
python3.13-asyncmy> creating /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/__init__.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/binlogstream.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/bitmap.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/column.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/constants.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/errors.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/events.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/gtid.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/packets.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/row_events.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/table.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/replication/utils.py -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/replication
python3.13-asyncmy> copying asyncmy/charset.pxd -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/charset.pyx -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/connection.pyx -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/converters.pyx -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/cursors.pyx -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/errors.pyx -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/pool.pyx -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/protocol.pyx -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/charset.c -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/connection.c -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/converters.c -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/cursors.c -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/errors.c -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/pool.c -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> copying asyncmy/protocol.c -> /build/source/build/lib.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> running build_ext
python3.13-asyncmy> building 'asyncmy.charset' extension
python3.13-asyncmy> creating /build/source/build/temp.linux-x86_64-cpython-313/asyncmy
python3.13-asyncmy> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/include/python3.13 -c asyncmy/charset.c -o /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/charset.o
python3.13-asyncmy> gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/charset.o -L/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib -o /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/charset.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> building 'asyncmy.connection' extension
python3.13-asyncmy> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/include/python3.13 -c asyncmy/connection.c -o /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/connection.o
python3.13-asyncmy> asyncmy/connection.c: In function ‘__pyx_gb_7asyncmy_10connection_11MySQLResult_9generator25’:
python3.13-asyncmy> asyncmy/connection.c:30398:52: warning: overflow in conversion from ‘long unsigned int’ to ‘int’ changes value from ‘18446744073709551615’ to ‘-1’ [-Woverflow]
python3.13-asyncmy> 30398 |     __pyx_cur_scope->__pyx_v_self->affected_rows = 0xFFFFFFFFFFFFFFFF;
python3.13-asyncmy>       |                                                    ^~~~~~~~~~~~~~~~~~
python3.13-asyncmy> gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/connection.o -L/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib -o /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/connection.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> building 'asyncmy.converters' extension
python3.13-asyncmy> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/include/python3.13 -c asyncmy/converters.c -o /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/converters.o
python3.13-asyncmy> gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/converters.o -L/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib -o /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/converters.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> building 'asyncmy.cursors' extension
python3.13-asyncmy> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/include/python3.13 -c asyncmy/cursors.c -o /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/cursors.o
python3.13-asyncmy> asyncmy/cursors.c: In function ‘__pyx_f_7asyncmy_7cursors_6Cursor__ensure_bytes’:
python3.13-asyncmy> asyncmy/cursors.c:6725:13: warning: variable ‘__pyx_v_encoding’ set but not used [-Wunused-but-set-variable]
python3.13-asyncmy>  6725 |   PyObject *__pyx_v_encoding = ((PyObject *)Py_None);
python3.13-asyncmy>       |             ^~~~~~~~~~~~~~~~
python3.13-asyncmy> gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/cursors.o -L/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib -o /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/cursors.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> building 'asyncmy.errors' extension
python3.13-asyncmy> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/include/python3.13 -c asyncmy/errors.c -o /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/errors.o
python3.13-asyncmy> gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/errors.o -L/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib -o /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/errors.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> building 'asyncmy.pool' extension
python3.13-asyncmy> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/include/python3.13 -c asyncmy/pool.c -o /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/pool.o
python3.13-asyncmy> gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/pool.o -L/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib -o /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/pool.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> building 'asyncmy.protocol' extension
python3.13-asyncmy> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/include/python3.13 -c asyncmy/protocol.c -o /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/protocol.o
python3.13-asyncmy> gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/q42y30akm86ph3pzzdrp5qyrm7pg6sqy-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib /build/source/build/temp.linux-x86_64-cpython-313/asyncmy/protocol.o -L/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib -o /build/source/build/lib.linux-x86_64-cpython-313/asyncmy/protocol.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> Successfully built asyncmy-0.2.10-cp313-cp313-manylinux_2_40_x86_64.whl
python3.13-asyncmy> Finished creating a wheel...
python3.13-asyncmy> Finished executing pypaBuildPhase
python3.13-asyncmy> buildPhase completed in 45 seconds
python3.13-asyncmy> Running phase: pythonRuntimeDepsCheckHook
python3.13-asyncmy> Executing pythonRuntimeDepsCheck
python3.13-asyncmy> Checking runtime dependencies for asyncmy-0.2.10-cp313-cp313-manylinux_2_40_x86_64.whl
python3.13-asyncmy> Finished executing pythonRuntimeDepsCheck
python3.13-asyncmy> Running phase: installPhase
python3.13-asyncmy> Executing pypaInstallPhase
python3.13-asyncmy> Successfully installed asyncmy-0.2.10-cp313-cp313-manylinux_2_40_x86_64.whl
python3.13-asyncmy> Finished executing pypaInstallPhase
python3.13-asyncmy> Running phase: pythonOutputDistPhase
python3.13-asyncmy> Executing pythonOutputDistPhase
python3.13-asyncmy> Finished executing pythonOutputDistPhase
python3.13-asyncmy> Running phase: fixupPhase
python3.13-asyncmy> shrinking RPATHs of ELF executables and libraries in /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10
python3.13-asyncmy> shrinking /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10/lib/python3.13/site-packages/asyncmy/charset.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> shrinking /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10/lib/python3.13/site-packages/asyncmy/connection.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> shrinking /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10/lib/python3.13/site-packages/asyncmy/converters.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> shrinking /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10/lib/python3.13/site-packages/asyncmy/cursors.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> shrinking /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10/lib/python3.13/site-packages/asyncmy/errors.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> shrinking /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10/lib/python3.13/site-packages/asyncmy/pool.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> shrinking /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10/lib/python3.13/site-packages/asyncmy/protocol.cpython-313-x86_64-linux-gnu.so
python3.13-asyncmy> checking for references to /build/ in /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10...
python3.13-asyncmy> patching script interpreter paths in /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10
python3.13-asyncmy> stripping (with command strip and flags -S -p) in  /nix/store/dcvcrkswm7z24qi6dv3h2fkn12flzamg-python3.13-asyncmy-0.2.10/lib
python3.13-asyncmy> shrinking RPATHs of ELF executables and libraries in /nix/store/y0dka29qml156kygrh0nn0a1zzb2k5lv-python3.13-asyncmy-0.2.10-dist
python3.13-asyncmy> checking for references to /build/ in /nix/store/y0dka29qml156kygrh0nn0a1zzb2k5lv-python3.13-asyncmy-0.2.10-dist...
python3.13-asyncmy> patching script interpreter paths in /nix/store/y0dka29qml156kygrh0nn0a1zzb2k5lv-python3.13-asyncmy-0.2.10-dist
python3.13-asyncmy> Executing pythonRemoveTestsDir
python3.13-asyncmy> Finished executing pythonRemoveTestsDir
python3.13-asyncmy> Running phase: pythonCatchConflictsPhase
python3.13-asyncmy> Running phase: pythonRemoveBinBytecodePhase
python3.13-asyncmy> Running phase: pythonImportsCheckPhase
python3.13-asyncmy> Executing pythonImportsCheckPhase
python3.13-asyncmy> Check whether the following modules can be imported: asyncmy
```
