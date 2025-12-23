From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlockmore: 5.84 -> 5.86
Date: Tue, 23 Dec 2025 02:23:40 +0000
Message-ID: <472979.c3684816243@nixpkgs.nixlore.dev>
In-Reply-To: <472979@nixpkgs.nixlore.dev>
References: <472979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472979#issuecomment-3684816243
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472979
- Attribute: `xlockmore`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).xlockmore.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/yzf105v7igy8hniy9l2sa3qnf2lcnhjl-xlockmore-5.86.tar.xz.drv
building '/nix/store/yzf105v7igy8hniy9l2sa3qnf2lcnhjl-xlockmore-5.86.tar.xz.drv'...
xlockmore> structuredAttrs is enabled
xlockmore> 
xlockmore> trying http://sillycycle.com/xlock/xlockmore-5.86.tar.xz
xlockmore>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
xlockmore>                                  Dload  Upload   Total   Spent    Left  Speed
xlockmore> 100  2027k 100  2027k   0     0  5350k     0  --:--:-- --:--:-- --:--:--  5349k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).xlockmore'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
xlockmore> rm -f pyro2.xpm ; ln -s ../pixmaps/l-xlock.xpm pyro2.xpm
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread pyro2.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread qix.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread rain.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread roll.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread rotor.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread scooter.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread shape.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread sierpinski.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread slip.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread space.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread sphere.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread spiral.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread spirolateral.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread spline.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread star.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread starfish.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread strange.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread swarm.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread swirl.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread t3d.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread tetris.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread thornbird.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread tik_tak.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread toneclock.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread triangle.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread tube.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread turtle.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread vines.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread voters.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread wator.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread wire.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread world.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread worm.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread xcl.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread xjack.c
xlockmore> g++ -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -pthread solitaire.cc
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread bomb.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread blank.c
xlockmore> gcc -Wnested-externs -Wno-format -c  -DHAVE_CONFIG_H -DDEF_FILESEARCHPATH=\"/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%C%S:/nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/%N%S\"   -I. -I.. -I.. -I../xlock/ -I../..  -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -I/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/include -g -O2 -pthread random.c
xlockmore> g++ -pthread -o ../xlock/xlock ../xlock/xlock.o ../xlock/passwd.o ../xlock/resource.o ../xlock/parsecmd.o  ../xlock/util.o ../xlock/logout.o ../xlock/mode.o ../xlock/xlockimage.o ../xlock/ras.o ../xlock/xbm.o  ../xlock/vis.o ../xlock/visgl.o ../xlock/color.o ../xlock/random.o ../xlock/iostuff.o ../xlock/automata.o  ../xlock/spline.o ../xlock/sound.o ../xlock/erase.o ../xlock/magick.o ../xlock/xshm.o  ../xlock/thread_util.o ../xlock/aligned_malloc.o ../xlock/vtlock.o ../xlock/vtlock_proc.o  anemone.o ant.o ant3d.o apollonian.o  ball.o bat.o blot.o  bouboule.o bounce.o braid.o bubble.o bug.o  clock.o coral.o crystal.o  daisy.o dclock.o decay.o deco.o deluxe.o demon.o  dilemma.o discrete.o dragon.o drift.o euler2d.o eyes.o  fadeplot.o fiberlamp.o flag.o flame.o flow.o forest.o  fzort.o galaxy.o goop.o grav.o  helix.o hop.o hyper.o  ico.o ifs.o image.o juggle.o julia.o kaleid.o kumppa.o  laser.o life.o life1d.o life3d.o  lightning.o lisa.o lissie.o loop.o lyapunov.o  mandelbrot.o marquee.o matrix.o maze.o  mountain.o munch.o nose.o  pacman.o paterson.o penrose.o petal.o petri.o  polyominoes.o puzzle.o pyro.o pyro2.o  qix.o rain.o roll.o rotor.o  scooter.o shape.o sierpinski.o slip.o  space.o sphere.o spiral.o spirolateral.o spline.o  star.o starfish.o strange.o swarm.o swirl.o  t3d.o tetris.o thornbird.o tik_tak.o toneclock.o  triangle.o tube.o turtle.o  vines.o voters.o  wator.o wire.o world.o worm.o xcl.o xjack.o   solitaire.o     bomb.o blank.o random.o    -Wl,-R:/nix/store/02967njjlkrskapfy99fpacns5d0znjr-libxinerama-1.1.5/lib     -L/nix/store/02967njjlkrskapfy99fpacns5d0znjr-libxinerama-1.1.5/lib  -lSM -lICE   -lXinerama -lpam -lX11 -lXext -lm
xlockmore> ../xlock/xlock BUILD COMPLETE
xlockmore> 
xlockmore> make[1]: Leaving directory '/build/xlockmore-5.86/modes'
xlockmore> make[1]: Entering directory '/build/xlockmore-5.86/xmlock'
xlockmore> make[1]: Nothing to be done for 'all'.
xlockmore> make[1]: Leaving directory '/build/xlockmore-5.86/xmlock'
xlockmore> make[1]: Entering directory '/build/xlockmore-5.86/xglock'
xlockmore> make[1]: Nothing to be done for 'all'.
xlockmore> make[1]: Leaving directory '/build/xlockmore-5.86/xglock'
xlockmore> buildPhase completed in 38 seconds
xlockmore> Running phase: installPhase
xlockmore> install flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash install
xlockmore> make[1]: Entering directory '/build/xlockmore-5.86/xlock'
xlockmore> make[1]: Nothing to be done for 'install'.
xlockmore> make[1]: Leaving directory '/build/xlockmore-5.86/xlock'
xlockmore> make[1]: Entering directory '/build/xlockmore-5.86/modes/glx'
xlockmore> make[1]: Nothing to be done for 'install'.
xlockmore> make[1]: Leaving directory '/build/xlockmore-5.86/modes/glx'
xlockmore> make[1]: Entering directory '/build/xlockmore-5.86/modes'
xlockmore> ../mkinstalldirs /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/bin
xlockmore> mkdir -p -- /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/bin
xlockmore> /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c  ../xlock/xlock /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/bin
xlockmore> #mkdir -p /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/lib/X11/xlock/modules
xlockmore> #cp *.xlk /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/lib/X11/xlock/modules
xlockmore> #cp glx/*.xlk /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/lib/X11/xlock/modules
xlockmore> ../mkinstalldirs /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/man/man1
xlockmore> mkdir -p -- /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/man/man1
xlockmore> /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ../xlock/xlock.man /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/man/man1/xlock.1
xlockmore> ../mkinstalldirs /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults
xlockmore> mkdir -p -- /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults
xlockmore> /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ../xlock/XLock.ad /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/XLock
xlockmore> #sed 's;^XLock.program: fortune;XLock.program: ;' ../xlock/XLock.ad > ../xlock/XLock.ad.tmp
xlockmore> #/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ../xlock/XLock.ad.tmp /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/X11/app-defaults/XLock
xlockmore> #rm -f ../xlock/XLock.ad.tmp
xlockmore> ../mkinstalldirs /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/bin
xlockmore> /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c ../etc/play.sh /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/bin
xlockmore> ../mkinstalldirs /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/xlock/sounds
xlockmore> mkdir -p -- /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/xlock/sounds
xlockmore> /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ../sounds/complete.au /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/xlock/sounds
xlockmore> /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ../sounds/identify-please.au /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/xlock/sounds
xlockmore> /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ../sounds/not-programmed.au /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/xlock/sounds
xlockmore> /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ../sounds/thank-you.au /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/xlock/sounds
xlockmore> install COMPLETE
xlockmore> 
xlockmore> make[1]: Leaving directory '/build/xlockmore-5.86/modes'
xlockmore> make[1]: Entering directory '/build/xlockmore-5.86/xmlock'
xlockmore> make[1]: Nothing to be done for 'install'.
xlockmore> make[1]: Leaving directory '/build/xlockmore-5.86/xmlock'
xlockmore> make[1]: Entering directory '/build/xlockmore-5.86/xglock'
xlockmore> make[1]: Nothing to be done for 'install'.
xlockmore> make[1]: Leaving directory '/build/xlockmore-5.86/xglock'
xlockmore> Running phase: fixupPhase
xlockmore> shrinking RPATHs of ELF executables and libraries in /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86
xlockmore> shrinking /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/bin/xlock
xlockmore> checking for references to /build/ in /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86...
xlockmore> gzipping man pages under /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/share/man/
xlockmore> patching script interpreter paths in /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86
xlockmore> /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/bin/play.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
xlockmore> stripping (with command strip and flags -S -p) in  /nix/store/yyd83901ck7s2myznsbbvnhj9rd0466d-xlockmore-5.86/bin
```
