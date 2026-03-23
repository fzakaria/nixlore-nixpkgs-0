From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:26:25 +0000
Message-ID: <502210.c4108543313@nixpkgs.nixlore.dev>
In-Reply-To: <502210@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#issuecomment-4108543313
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502210 -p stirling-pdf -p stirling-pdf.passthru.tests`
Commit: [`fb60eb72c80f15557f3e853d7f0d6e3ad4d94673`](https://github.com/NixOS/nixpkgs/commit/fb60eb72c80f15557f3e853d7f0d6e3ad4d94673) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb60eb72c80f15557f3e853d7f0d6e3ad4d94673..pull/502210/head))
Merge: [`3e53f8531a7c1f54706d7d9600e26c4356dc796a`](https://github.com/NixOS/nixpkgs/commit/3e53f8531a7c1f54706d7d9600e26c4356dc796a)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23425396002

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- stirling-pdf
- stirling-pdf.passthru.tests.basic
- stirling-pdf.passthru.tests.stirling-pdf-desktop
- stirling-pdf.passthru.tests.stirling-pdf-modular

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- stirling-pdf.passthru.tests.basic
- stirling-pdf.passthru.tests.stirling-pdf-desktop
- stirling-pdf.passthru.tests.stirling-pdf-modular

  :white_check_mark: 1 package built:

- stirling-pdf

---

Error logs: `aarch64-linux`

stirling-pdf.passthru.tests.basic
<pre>machine # [  588.482812] systemd[1]: Finished Virtual Console Setup.
machine # [  589.269400] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [  596.281060] systemd-logind[651]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [  765.474925] Stirling-PDF[635]: 07:19:24.115 [main] INFO  s.s.S.config.MultipartConfiguration - Using default multipart file upload limit: 2000MB
machine # [  843.861841] Stirling-PDF[635]: 07:20:42.505 [main] INFO  s.s.p.s.configuration.DatabaseConfig - Using default H2 database
machine # [  922.302693] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  924.501016] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  924.502854] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     machine.wait_for_open_port(8080)
!!!
!!! RequestedAssertionFailed: action timed out after 901.07 seconds (timeout=900)
cleanup
kill QemuMachine (pid 10)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>

stirling-pdf.passthru.tests.stirling-pdf-desktop
<pre>server # [  301.676778] Stirling-PDF[623]: 07:11:40.139 [main] INFO  s.software.SPDF.SPDFApplication - Custom settings file: ./configs/custom_settings.yml
server # [  378.127284] Stirling-PDF[623]:  ____ _____ ___ ____  _     ___ _   _  ____       ____  ____  _____
server # [  378.157952] Stirling-PDF[623]: / ___|_   _|_ _|  _ \| |   |_ _| \ | |/ ___|     |  _ \|  _ \|  ___|
server # [  378.173774] Stirling-PDF[623]: \___ \ | |  | || |_) | |    | ||  \| | |  _ _____| |_) | | | | |_
server # [  378.175217] Stirling-PDF[623]:  ___) || |  | ||  _ &lt;| |___ | || |\  | |_| |_____|  __/| |_| |  _|
server # [  378.185333] Stirling-PDF[623]: |____/ |_| |___|_| \_\_____|___|_| \_|\____|     |_|   |____/|_|
server # [  378.186979] Stirling-PDF[623]: Powered by Spring Boot 4.0.3
server # [  388.658564] Stirling-PDF[623]: 07:13:07.098 [main] INFO  s.software.SPDF.SPDFApplication - Starting SPDFApplication v2.5.3 using Java 25.0.2 with PID 623 (/nix/store/mrqgjcicm1cs9fxwfgz5qcm1wgqdk18v-stirling-pdf-2.6.0/share/stirling-pdf/Stirling-PDF.jar started by stirling-pdf in /var/lib/private/stirling-pdf)
server # [  388.884962] Stirling-PDF[623]: 07:13:07.343 [main] INFO  s.software.SPDF.SPDFApplication - The following 1 profile is active: &quot;security&quot;
server # [  390.675481] input: QEMU Virtio Keyboard as /devices/platform/4010000000.pcie/pci0000:00/0000:00:08.0/virtio7/input/input3
server # [  422.941736] systemd[1]: Starting Virtual Console Setup...
server # [  429.681523] systemd[1]: Finished Virtual Console Setup.
server # [  432.369234] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
server # [  438.143732] systemd-logind[639]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
timeout reached; test terminating...
kill QemuMachine (pid 10)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
vde_switch: EOF on stdin, cleaning up and exiting
Terminated                 /nix/store/qs6w5ld31k7iyh2nralfv20jzvgkzfid-nixos-test-driver-stirling-pdf-desktop/bin/nixos-test-driver -o $out</pre>

stirling-pdf.passthru.tests.stirling-pdf-modular
<pre>machine # [  888.618514] systemd[1]: Stopped Virtual Console Setup.
machine # [  888.708818] systemd[1]: Starting Virtual Console Setup...
machine # [  898.118767] systemd[1]: Finished Virtual Console Setup.
machine # [  900.699316] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [  900.742032] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  905.389153] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  905.398092] systemd[1]: Finished Cleanup of Temporary Directories.
machine # [  917.499798] systemd-logind[664]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
!!!     machine.wait_for_open_port(8080)
!!!
!!! RequestedAssertionFailed: action timed out after 900.76 seconds (timeout=900)
cleanup
kill QemuMachine (pid 10)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>
