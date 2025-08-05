From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icestorm: 2020.12.04 -> 0-unstable-2025-06-03
Date: Tue, 05 Aug 2025 10:45:37 +0000
Message-ID: <430846.c3154680237@nixpkgs.nixlore.dev>
In-Reply-To: <430846@nixpkgs.nixlore.dev>
References: <430846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430846#issuecomment-3154680237
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430846`

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/16746265085

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- arachne-pnr
- glasgow
- glasgow.dist
- icestorm
- nextpnr
- nextpnrWithGui

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- arachne-pnr
- glasgow
- glasgow.dist
- icestorm
- nextpnr
- nextpnrWithGui

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- arachne-pnr
- glasgow
- glasgow.dist
- icestorm
- nextpnr
- nextpnrWithGui

---

Error logs: `x86_64-darwin`

icestorm
<pre>cp chipdb-5k.txt     /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/share/icebox/
cp chipdb-u4k.txt    /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/share/icebox/
cp chipdb-lm4k.txt   /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/share/icebox/
cp icebox.py         /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox.py
cp iceboxdb.py       /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/iceboxdb.py
cp icebox_chipdb.py  /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_chipdb
cp icebox_diff.py    /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_diff
cp icebox_explain.py /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_explain
cp icebox_asc2hlc.py /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_asc2hlc
cp icebox_hlc2asc.py /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_hlc2asc
cp icebox_colbuf.py  /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_colbuf
cp icebox_html.py    /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_html
cp icebox_maps.py    /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_maps
cp icebox_vlog.py    /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_vlog
cp icebox_stat.py    /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox_stat
sed -i '' 's+import iceboxdb+import iceboxdb as iceboxdb+g' /nix/store/xqz0kh7gy6yipcjq3sfi66pwvlj96jdc-icestorm-0-unstable-2025-06-03/bin/icebox.py
sed: can't read s+import iceboxdb+import iceboxdb as iceboxdb+g: No such file or directory
make[1]: *** [Makefile:65: install] Error 2
make[1]: Leaving directory '/nix/build/nix-build-icestorm-0-unstable-2025-06-03.drv-4396-311383940/source/icebox'
make: *** [Makefile:13: install] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- arachne-pnr
- glasgow
- glasgow.dist
- icestorm
- nextpnr
- nextpnrWithGui

---

Error logs: `aarch64-darwin`

icestorm
<pre>cp chipdb-5k.txt     /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/share/icebox/
cp chipdb-u4k.txt    /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/share/icebox/
cp chipdb-lm4k.txt   /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/share/icebox/
cp icebox.py         /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox.py
cp iceboxdb.py       /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/iceboxdb.py
cp icebox_chipdb.py  /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_chipdb
cp icebox_diff.py    /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_diff
cp icebox_explain.py /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_explain
cp icebox_asc2hlc.py /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_asc2hlc
cp icebox_hlc2asc.py /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_hlc2asc
cp icebox_colbuf.py  /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_colbuf
cp icebox_html.py    /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_html
cp icebox_maps.py    /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_maps
cp icebox_vlog.py    /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_vlog
cp icebox_stat.py    /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox_stat
sed -i '' 's+import iceboxdb+import iceboxdb as iceboxdb+g' /nix/store/1mf3fdxnkikwh8m4m79rr2fq6yvcs0s6-icestorm-0-unstable-2025-06-03/bin/icebox.py
sed: can't read s+import iceboxdb+import iceboxdb as iceboxdb+g: No such file or directory
make[1]: *** [Makefile:65: install] Error 2
make[1]: Leaving directory '/nix/build/nix-build-icestorm-0-unstable-2025-06-03.drv-3606-1424019685/source/icebox'
make: *** [Makefile:13: install] Error 2</pre>
