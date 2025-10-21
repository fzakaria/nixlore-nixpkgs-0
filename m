From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] bcachefs-tools: 1.31.7 -> 1.31.11
Date: Tue, 21 Oct 2025 14:49:17 +0000
Message-ID: <454223.c3427091208@nixpkgs.nixlore.dev>
In-Reply-To: <454223@nixpkgs.nixlore.dev>
References: <454223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454223#issuecomment-3427091208
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454223`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18687699798

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- bcachefs-tools
- bcachefs-tools.dkms
- linuxKernel.packages.linux_6_16.bcachefs
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_17.bcachefs)
- linuxPackages_latest-libre.bcachefs (linuxKernel.packages.linux_latest_libre.bcachefs)
- linuxPackages_lqx.bcachefs (linuxKernel.packages.linux_lqx.bcachefs)
- linuxPackages_xanmod_latest.bcachefs (linuxKernel.packages.linux_xanmod_latest.bcachefs, linuxPackages_xanmod_stable.bcachefs)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)

---

Error logs: `x86_64-linux`

bcachefs-tools
<pre>checking for references to /build/ in /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11...
gzipping man pages under /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/share/man/
moving /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/sbin/* to /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/bin
patching script interpreter paths in /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11
/nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/etc/initramfs-tools/scripts/local-premount/bcachefs: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/sh&quot;
/nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/etc/initramfs-tools/hooks/bcachefs: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/sh&quot;
stripping (with command strip and flags -S -p) in  /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/lib /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/bin /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/sbin
shrinking RPATHs of ELF executables and libraries in /nix/store/c92l244xxxakxivysapvpdpw1biqrsb6-bcachefs-tools-1.31.11-dkms
checking for references to /build/ in /nix/store/c92l244xxxakxivysapvpdpw1biqrsb6-bcachefs-tools-1.31.11-dkms...
patching script interpreter paths in /nix/store/c92l244xxxakxivysapvpdpw1biqrsb6-bcachefs-tools-1.31.11-dkms
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing udevCheckPhase

1 udev rules files have been checked.
  Success: 1
  Fail:    0
Finished udevCheckPhase
Executing versionCheckPhase
versionCheckHook: /nix/store/12pia5dx5kipmfi9gnkdrj8sc70qvks6-bcachefs-tools-1.31.11/bin/bcachefs-tools was not found, or is not an executable</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- bcachefs-tools
- bcachefs-tools.dkms
- linuxKernel.packages.linux_6_16.bcachefs
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_17.bcachefs)
- linuxPackages_latest-libre.bcachefs (linuxKernel.packages.linux_latest_libre.bcachefs)

---

Error logs: `aarch64-linux`

bcachefs-tools
<pre>checking for references to /build/ in /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11...
gzipping man pages under /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/share/man/
moving /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/sbin/* to /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/bin
patching script interpreter paths in /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11
/nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/etc/initramfs-tools/scripts/local-premount/bcachefs: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/s68ja06r60xbs51k8lrdciva4di46y61-bash-5.2p37/bin/sh&quot;
/nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/etc/initramfs-tools/hooks/bcachefs: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/s68ja06r60xbs51k8lrdciva4di46y61-bash-5.2p37/bin/sh&quot;
stripping (with command strip and flags -S -p) in  /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/lib /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/bin /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/sbin
shrinking RPATHs of ELF executables and libraries in /nix/store/bl2m61wzn9sa3bvmscbpwk4h5iz2gb1g-bcachefs-tools-1.31.11-dkms
checking for references to /build/ in /nix/store/bl2m61wzn9sa3bvmscbpwk4h5iz2gb1g-bcachefs-tools-1.31.11-dkms...
patching script interpreter paths in /nix/store/bl2m61wzn9sa3bvmscbpwk4h5iz2gb1g-bcachefs-tools-1.31.11-dkms
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing udevCheckPhase

1 udev rules files have been checked.
  Success: 1
  Fail:    0
Finished udevCheckPhase
Executing versionCheckPhase
versionCheckHook: /nix/store/jgxsn27kmahhxfjmxvji706rasg071jg-bcachefs-tools-1.31.11/bin/bcachefs-tools was not found, or is not an executable</pre>
