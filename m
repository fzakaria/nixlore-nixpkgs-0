From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 23.5 -> 25.0
Date: Wed, 22 Oct 2025 11:45:07 +0000
Message-ID: <454283.r3365417559@nixpkgs.nixlore.dev>
In-Reply-To: <454283@nixpkgs.nixlore.dev>
References: <454283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454283#pullrequestreview-3365417559
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on both supported platforms

## `nixpkgs-review` result for [#454283](https://github.com/NixOS/nixpkgs/pull/454283)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454283`
Commit: [`7a2e916f0376e343a8795532f3a2824e9ce11f45`](https://github.com/NixOS/nixpkgs/commit/7a2e916f0376e343a8795532f3a2824e9ce11f45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a2e916f0376e343a8795532f3a2824e9ce11f45..pull/454283/head))
Merge: [`f12a476560bce7bcefc99a2ffb9093b028295a49`](https://github.com/NixOS/nixpkgs/commit/f12a476560bce7bcefc99a2ffb9093b028295a49)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/18713778178

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- hw-probe
- hwinfo
- hwinfo.bin
- hwinfo.dev
- hwinfo.lib
- nixos-facter

---

Error logs: `x86_64-linux`

hwinfo
<pre>	install -m 644 /build/source/src/libhd.a /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/lib ; \
fi
install -m 644 hwinfo.pc /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/lib/pkgconfig
install -m 644 src/hd/hd.h /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/include
perl -pi -e &quot;s/define\s+HD_VERSION\b.*/define HD_VERSION\t\t25/&quot; /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/include/hd.h
perl -pi -e &quot;s/define\s+HD_MINOR_VERSION\b.*/define HD_MINOR_VERSION\t0/&quot; /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/include/hd.h
install -m 755 getsysinfo /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/bin
install -m 755 src/isdn/cdb/mk_isdnhwdb /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/bin
install -d -m 755 /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/share/hwinfo
install -d -m 755 /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/var/lib/hardware/udi
install -m 644 src/isdn/cdb/ISDN.CDB.txt /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/share/hwinfo
install -m 644 src/isdn/cdb/ISDN.CDB.hwdb /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/share/hwinfo
Moving /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/bin to /nix/store/f9ay9ng9avivln1lk4l3rgkcm2s1q08w-hwinfo-25.0-bin/bin
Moving /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/lib to /nix/store/sjwy7qc1nag98mhbhj1ccfa17xavb5gp-hwinfo-25.0-lib/lib
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Moving /nix/store/7iz42k8f5vr6w6h7lb27mn7b5id8zwi9-hwinfo-25.0/include to /nix/store/7g1z5yhg198blijzz9xl62aw8l0gwrjf-hwinfo-25.0-dev/include
Moving /nix/store/sjwy7qc1nag98mhbhj1ccfa17xavb5gp-hwinfo-25.0-lib/lib/pkgconfig to /nix/store/7g1z5yhg198blijzz9xl62aw8l0gwrjf-hwinfo-25.0-dev/lib/pkgconfig
Patching &#x27;/nix/store/7g1z5yhg198blijzz9xl62aw8l0gwrjf-hwinfo-25.0-dev/lib/pkgconfig/hwinfo.pc&#x27; includedir to output /nix/store/7g1z5yhg198blijzz9xl62aw8l0gwrjf-hwinfo-25.0-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/f9ay9ng9avivln1lk4l3rgkcm2s1q08w-hwinfo-25.0-bin</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- hw-probe
- hwinfo
- hwinfo.bin
- hwinfo.dev
- hwinfo.lib
- nixos-facter

---

Error logs: `aarch64-linux`

hwinfo
<pre>make[2]: Leaving directory &#x27;/build/source/src/isdn&#x27;
make[2]: Entering directory &#x27;/build/source/src/ids&#x27;
cc -c -O2 -Wall -Wno-pointer-sign -pipe -g   -I/build/source/src/hd -O2 -Wall -Wno-pointer-sign -pipe -g -fPIC -fvisibility=hidden  -I../src/hd -O2 -Wall -Wno-pointer-sign -pipe -g -fPIC -fvisibility=hidden  -I../../src/hd  -Lsrc hd_ids.c
ar r ../../src/libhd.a hd_ids.o
make[2]: Leaving directory &#x27;/build/source/src/ids&#x27;
cc -shared -O2 -Wall -Wno-pointer-sign -pipe -g   -I/build/source/src/hd -O2 -Wall -Wno-pointer-sign -pipe -g -fPIC -fvisibility=hidden  -I../src/hd  -Lsrc -Wl,--whole-archive ../src/libhd.a -Wl,--no-whole-archive \
	-Wl,-soname=libhd.so.25 \
	-o ../src/libhd.so.25.0 -luuid
ln -snf libhd.so.25.0 libhd.so.25
ln -snf libhd.so.25 libhd.so
make[1]: Leaving directory &#x27;/build/source/src&#x27;
cc -c -O2 -Wall -Wno-pointer-sign -pipe -g   -I/build/source/src/hd  -Lsrc hwinfo.c
hwinfo.c: In function &#x27;do_test&#x27;:
hwinfo.c:796:7: warning: ignoring return value of &#x27;fgets&#x27; declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  796 |       fgets(buf, sizeof buf, stdin);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
hwinfo.c: In function &#x27;do_chroot&#x27;:
hwinfo.c:1392:10: warning: ignoring return value of &#x27;chdir&#x27; declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
 1392 |   if(!i) chdir(&quot;/&quot;);
      |          ^~~~~~~~~~</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
