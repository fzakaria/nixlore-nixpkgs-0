From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rclone: 1.76.0 -> 1.76.1; python3Packages.rclone-python: 0.1.23 -> 0.1.25
Date: Thu, 10 Dec 2026 06:48:04 +0000
Message-ID: <600049.c7577811463@nixpkgs.nixlore.dev>
In-Reply-To: <600049@nixpkgs.nixlore.dev>
References: <600049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600049#issuecomment-7577811463
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600049 --tests`
Commit: `59f0af373d88fa6fdb1e2e6ab91afdfea1f6d5b4`

---
### `x86_64-linux`

  ✅ 4 tests built:

- resticprofile.tests.version
- prometheus-restic-exporter.tests.restic-exporter
- zerobyte.tests.zerobyte
- restic.tests.restic

  ✅ 18 packages built:

- git-annex-remote-rclone
- librclone (rclone.tests.librclone)
- backrest
- python313Packages.rclone-python
- python314Packages.rclone-python
- rclone
- redu
- restic
- prometheus-restic-exporter
- ludusavi
- zerobyte
- restique
- filen-desktop
- resticprofile
- deja-dup
- restic-browser
- irori-unwrapped
- irori

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- prometheus-restic-exporter.tests.restic-exporter
- zerobyte.tests.zerobyte
- restic.tests.restic

  ✅ 1 test built:

- resticprofile.tests.version

  ✅ 17 packages built:

- librclone (rclone.tests.librclone)
- backrest
- git-annex-remote-rclone
- restic
- resticprofile
- rclone
- python314Packages.rclone-python
- zerobyte
- python313Packages.rclone-python
- ludusavi
- redu
- restique
- prometheus-restic-exporter
- filen-desktop
- deja-dup
- restic-browser
- irori-unwrapped

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- filen-desktop

  ✅ 1 test built:

- resticprofile.tests.version

  ✅ 12 packages built:

- git-annex-remote-rclone
- librclone (rclone.tests.librclone)
- rclone
- backrest
- restic
- resticprofile
- redu
- python314Packages.rclone-python
- python313Packages.rclone-python
- restique
- ludusavi
- prometheus-restic-exporter

---

prometheus-restic-exporter.tests.restic-exporter
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/2hwgy1k70niw6pz00v20d08lav4sfjws-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 275, in _init_nspawn_environment
    subprocess.run([&quot;ln&quot;, &quot;-s&quot;, &quot;/run&quot;, &quot;/var/run&quot;], check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 555, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...&lt;5 lines&gt;...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 1990, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: &#x27;ln&#x27;</pre>

zerobyte.tests.zerobyte
<pre>    ^
  File &quot;/nix/store/6p1vc0shgh65clh9dm4gaa7whx1jg1mi-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 497, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/6p1vc0shgh65clh9dm4gaa7whx1jg1mi-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 996, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/6p1vc0shgh65clh9dm4gaa7whx1jg1mi-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1285, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/6p1vc0shgh65clh9dm4gaa7whx1jg1mi-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1446, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>

---

filen-desktop
<pre>npm error gyp info spawn args [ &#x27;BUILDTYPE=Release&#x27;, &#x27;-C&#x27;, &#x27;build&#x27; ]
npm error ld: warning: dylib (/nix/store/n6r9h29fl1nl2yym40g9vbp0ad12jp3b-gettext-1.0/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (13.5)
npm error In file included from ../src/CanvasPattern.cc:6:
npm error ../src/Image.h:17:10: fatal error: &#x27;gif_lib.h&#x27; file not found
npm error    17 | #include &lt;gif_lib.h&gt;
npm error       |          ^~~~~~~~~~~
npm error 1 error generated.
npm error make: *** [canvas.target.mk:168: Release/obj.target/canvas/src/CanvasPattern.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/qykw7j67qfwg0ddj8ghzwvy3fhpkm284-nodejs-slim-24.22.3-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 25.6.0
npm error gyp ERR! command &quot;/nix/store/d9gkvl4kfkfmdwj0g2wf9q0k9bhy71p7-nodejs-slim-24.22.3/bin/node&quot; &quot;/nix/store/qykw7j67qfwg0ddj8ghzwvy3fhpkm284-nodejs-slim-24.22.3-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/var/nix/builds/nix-56247-707934423/source/node_modules/canvas
npm error gyp ERR! node -v v24.22.3
npm error gyp ERR! node-gyp -v v12.4.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 3.1.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/var/nix/builds/nix-56247-707934423/cache/_logs/2026-12-10T06_41_52_371Z-debug-0.log</pre>
