From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyzstd:_0.17.0_=E2=86=92_0.18.0?=
Date: Tue, 07 Oct 2025 16:47:15 +0000
Message-ID: <449557.c3377720997@nixpkgs.nixlore.dev>
In-Reply-To: <449557@nixpkgs.nixlore.dev>
References: <449557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449557#issuecomment-3377720997
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449557`
Commit: [`0d15eff9fb4ae3dd7025f2495526716e6b56982e`](https://github.com/NixOS/nixpkgs/commit/0d15eff9fb4ae3dd7025f2495526716e6b56982e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d15eff9fb4ae3dd7025f2495526716e6b56982e..pull/449557/head))
Merge: [`b04aa957ae5c576c0f1034349a69ed0943cc77fb`](https://github.com/NixOS/nixpkgs/commit/b04aa957ae5c576c0f1034349a69ed0943cc77fb)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/18319305801

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 96 packages failed to build:

- authentik
- calibre-web
- calibre-web.dist
- game-rs
- glitchtip
- heroic
- heroic-unwrapped
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- nero-umu
- netbox (netbox_4_3)
- pretix
- pretix.dist
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.django-q2
- python312Packages.django-q2.dist
- python312Packages.django-ratelimit
- python312Packages.django-ratelimit.dist
- python312Packages.django-redis
- python312Packages.django-redis.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python312Packages.python-redis-lock
- python312Packages.python-redis-lock.dist
- python312Packages.pyzstd
- python312Packages.pyzstd.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.django-ratelimit
- python313Packages.django-ratelimit.dist
- python313Packages.django-redis
- python313Packages.django-redis.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- python313Packages.pyzstd
- python313Packages.pyzstd.dist
- umu-launcher
- umu-launcher-unwrapped
- unblob
- unblob.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python312Packages.pyzstd
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jrmxrzvcszx28bx2p8rq5r6k600b0x2z-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/build_script/pyzstd_pep517.py&quot;, line 10, in get_requires_for_build_wheel
    return _orig.get_requires_for_build_wheel(config_settings) + requires
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
  File &quot;/nix/store/qjf1gcp4zlwzdcrb4gz01pjh8sxi516m-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
  File &quot;&lt;string&gt;&quot;, line 256, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 123, in do_setup
  File &quot;&lt;string&gt;&quot;, line 27, in read_stuff
FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/zstd/LICENSE&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.pyzstd
<pre>  File &quot;/nix/store/5x6qv3l05ykslysl3k94hz4vxf88hnfs-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/build/source/build_script/pyzstd_pep517.py&quot;, line 10, in get_requires_for_build_wheel
    return _orig.get_requires_for_build_wheel(config_settings) + requires
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/yibmks4i48rxjd2z44d679881gw7p8f2-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 256, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 123, in do_setup
  File &quot;&lt;string&gt;&quot;, line 27, in read_stuff
FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/zstd/LICENSE&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 91 packages failed to build:

- authentik
- calibre-web
- calibre-web.dist
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- netbox (netbox_4_3)
- pretix
- pretix.dist
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.django-q2
- python312Packages.django-q2.dist
- python312Packages.django-ratelimit
- python312Packages.django-ratelimit.dist
- python312Packages.django-redis
- python312Packages.django-redis.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python312Packages.python-redis-lock
- python312Packages.python-redis-lock.dist
- python312Packages.pyzstd
- python312Packages.pyzstd.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.django-ratelimit
- python313Packages.django-ratelimit.dist
- python313Packages.django-redis
- python313Packages.django-redis.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- python313Packages.pyzstd
- python313Packages.pyzstd.dist
- umu-launcher-unwrapped
- unblob
- unblob.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

python312Packages.pyzstd
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xlza4p11vy30pjkhskaxyaxbwm2jpqsc-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/build_script/pyzstd_pep517.py&quot;, line 10, in get_requires_for_build_wheel
    return _orig.get_requires_for_build_wheel(config_settings) + requires
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
  File &quot;/nix/store/s0m1a0521r911dh7mn3zyn7pni8wzfbx-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
  File &quot;&lt;string&gt;&quot;, line 256, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 123, in do_setup
  File &quot;&lt;string&gt;&quot;, line 27, in read_stuff
FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/zstd/LICENSE&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.pyzstd
<pre>  File &quot;/nix/store/fv92xgh3yfax0v2i8ndl52fm7r82pggy-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/build/source/build_script/pyzstd_pep517.py&quot;, line 10, in get_requires_for_build_wheel
    return _orig.get_requires_for_build_wheel(config_settings) + requires
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/lpcpdggrvbpwp2c532fcc1i6xmk4nss7-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 256, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 123, in do_setup
  File &quot;&lt;string&gt;&quot;, line 27, in read_stuff
FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/zstd/LICENSE&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 64 packages failed to build:

- calibre-web
- calibre-web.dist
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_3)
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.django-q2
- python312Packages.django-q2.dist
- python312Packages.django-ratelimit
- python312Packages.django-ratelimit.dist
- python312Packages.django-redis
- python312Packages.django-redis.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python312Packages.python-redis-lock
- python312Packages.python-redis-lock.dist
- python312Packages.pyzstd
- python312Packages.pyzstd.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.django-ratelimit
- python313Packages.django-ratelimit.dist
- python313Packages.django-redis
- python313Packages.django-redis.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- python313Packages.pyzstd
- python313Packages.pyzstd.dist
- unblob
- unblob.dist

---

Error logs: `x86_64-darwin`

python312Packages.pyzstd
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8bh16sd5r2xvpz7plbsbr4i8b1bmypks-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-29022-2600711177/source/build_script/pyzstd_pep517.py&quot;, line 10, in get_requires_for_build_wheel
    return _orig.get_requires_for_build_wheel(config_settings) + requires
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
  File &quot;/nix/store/nasp6cdrrixz4x4m6vl45x9wjac3rk3y-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
  File &quot;&lt;string&gt;&quot;, line 256, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 123, in do_setup
  File &quot;&lt;string&gt;&quot;, line 27, in read_stuff
FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/build/nix-29022-2600711177/source/zstd/LICENSE&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.pyzstd
<pre>  File &quot;/nix/store/hi1mh3kmwc3jq624z1ibcz72fv7zc287-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/build/nix-29022-2600711178/source/build_script/pyzstd_pep517.py&quot;, line 10, in get_requires_for_build_wheel
    return _orig.get_requires_for_build_wheel(config_settings) + requires
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gs2j3r210sbn24jrqqjb5py2crha5f15-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gs2j3r210sbn24jrqqjb5py2crha5f15-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/gs2j3r210sbn24jrqqjb5py2crha5f15-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 256, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 123, in do_setup
  File &quot;&lt;string&gt;&quot;, line 27, in read_stuff
FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/build/nix-29022-2600711178/source/zstd/LICENSE&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
