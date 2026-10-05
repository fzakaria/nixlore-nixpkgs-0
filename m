From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Mon, 05 Oct 2026 03:03:18 +0000
Message-ID: <566699.c5987363511@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#issuecomment-5987363511
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566699 --additional-package ovn.tests`
Commit: `9e81d7e71e7d57d674b776f7ff1330d39e6dc649`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- ovn.tests.system-kernel

  :white_check_mark: 4 tests built:

- ovn.tests.basic
- ovn.tests.multiple-controllers
- ovn.tests.raft
- ovn.tests.system-userspace

  :white_check_mark: 39 packages built:

- appvm
- collectd
- diffoscope
- field-monitor
- gnome-boxes
- kraft
- libguestfs (python314Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- openvswitch
- openvswitch-dpdk
- ovn
- perlPackages.SysVirt (perl5Packages.SysVirt)
- pipework
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- python313Packages.libvirt-python
- python313Packages.xen
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- xen-guest-agent

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 9 packages failed to build:

- openvswitch
- openvswitch-dpdk
- ovn
- ovn.tests.basic
- ovn.tests.multiple-controllers
- ovn.tests.raft
- ovn.tests.system-kernel
- ovn.tests.system-userspace
- pipework

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- ovn.tests.system-kernel
- ovn.tests.system-userspace

  :x: 3 packages failed to build:

- ovn.tests.basic
- ovn.tests.multiple-controllers
- ovn.tests.raft

---

ovn.tests.system-kernel
<pre>!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `
!!!     if ! SKIP_UNSTABLE=yes make -C /build/source check-kernel; then
!!!       echo &quot;Some tests failed. Collecting logs for analysis...&quot;
!!!       find /build/source/tests/system-kmod-testsuite.dir -type f \
!!!         -exec echo &quot;==== Contents of {} ====&quot; \; \
!!!         -exec cat {} \;
!!!       exit 1
!!!     fi
!!!     ` failed (exit code 1)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
machine # [2026-10-05T02:45:10Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-05T02:45:10Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-05T02:45:10Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.10 seconds)</pre>

---

Error logs: `aarch64-linux`

openvswitch
<pre>ERROR: All 18 tests were run,
3 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bugs@openvswitch.org&gt;
   Subject: [openvswitch 4.0.0] testsuite: 54 55 1990 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:6559: check-local] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:5349: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:5351: check] Error 2</pre>

openvswitch-dpdk
<pre>ERROR: All 29 tests were run,
2 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bugs@openvswitch.org&gt;
   Subject: [openvswitch 4.0.0] testsuite: 54 55 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:6559: check-local] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:5349: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:5351: check] Error 2</pre>

ovn.tests.system-kernel
<pre>machine # [ 3594.154654] br-ext: left promiscuous mode
machine # [ 3594.169007] ovs-ext1: left promiscuous mode
machine # [ 3594.170942] br0: left promiscuous mode
machine # [ 3594.189880] br-int: left promiscuous mode
machine # [ 3594.197727] ovs-alice: left promiscuous mode
machine # [ 3594.199067] ovs-bob: left promiscuous mode
machine # [ 3594.204956] ovs-system: left promiscuous mode
machine # [ 3595.193183] systemd[1]: run-netns-bob.mount: Deactivated successfully.
machine # [ 3595.285297] systemd[1]: run-netns-alice.mount: Deactivated successfully.
machine # [ 3595.357708] systemd[1]: run-netns-ext1.mount: Deactivated successfully.
timeout reached; test terminating...
kill QemuMachine (pid 45)
machine # qemu-system-aarch64: terminating on signal 15 from pid 39 (/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/bin/python3.14)
cleanup
kill QemuMachine (pid 45)
machine # [2026-10-05T02:58:46Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-05T02:58:46Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-05T02:58:46Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.87 seconds)
Terminated                 /nix/store/d5ahq4a6qda2sk4jjrbnnn0k0shi4i02-nixos-test-driver-ovn-system-tests-kernel/bin/nixos-test-driver -o $out</pre>
