From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Fix build by updating hash of patch
Date: Mon, 22 Sep 2025 03:34:14 +0000
Message-ID: <441875.c3316648772@nixpkgs.nixlore.dev>
In-Reply-To: <441875@nixpkgs.nixlore.dev>
References: <441875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441875#issuecomment-3316648772
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441875`
Commit: [`82f4ba0dbacd53f0a1c8ec104ae3e706aad272a4`](https://github.com/NixOS/nixpkgs/commit/82f4ba0dbacd53f0a1c8ec104ae3e706aad272a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82f4ba0dbacd53f0a1c8ec104ae3e706aad272a4..pull/441875/head))
Merge: [`3c54b4cc0da4f5bdaea3ef9080f3d506175d1f80`](https://github.com/NixOS/nixpkgs/commit/3c54b4cc0da4f5bdaea3ef9080f3d506175d1f80)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17903315410

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 21 packages built:

- calamares
- calamares-nixos
- calamares.debug
- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- grub2_pvgrub_image
- grub2_pvhgrub_image
- grub2_xen
- grub2_xen_pvh
- grub2_xen_pvh.debug
- os-prober
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- timeshift
- woeusb
- woeusb-ng
- woeusb-ng.dist

---

Error logs: `x86_64-linux`

tests.devShellTools.nixos
<pre>docker # Adding manifests...
docker # Done.
docker # [  862.653124] dockerd[871]: time=&quot;2025-09-22T03:33:49.172523088Z&quot; level=info msg=&quot;Layer sha256:ceaac85cb0837ebe01ba634c9d6a06f9f876e012b3ea61535336d56937edeec2 cleaned up&quot;
docker # [  862.691331] dockerd[871]: time=&quot;2025-09-22T03:33:49.212020008Z&quot; level=info msg=&quot;Layer sha256:263c5a91d76cbe06ff38b36fa34afbafb8be02f8694a3d1c35a213c96abd1e94 cleaned up&quot;
docker # [  862.711903] dockerd[871]: time=&quot;2025-09-22T03:33:49.232578207Z&quot; level=info msg=&quot;Layer sha256:8dae808e589e787d98ff31a8f224aeb465ffb8461b062f9de79d930abb308b47 cleaned up&quot;
docker # [  862.731678] dockerd[871]: time=&quot;2025-09-22T03:33:49.252443581Z&quot; level=info msg=&quot;Layer sha256:2a44d47985b76bb6efb11a4b858967cefff20e246cae5b06d5b7eca11e78fe30 cleaned up&quot;
docker # [  862.740632] dockerd[871]: time=&quot;2025-09-22T03:33:49.261394160Z&quot; level=info msg=&quot;Layer sha256:2806b059b19eda00ba02bbe284c246777808c6865a8fb4811943238fb9372d30 cleaned up&quot;
docker # write /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 11 packages built:

- calamares
- calamares-nixos
- calamares.debug
- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- os-prober
- timeshift
- woeusb-ng
- woeusb-ng.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
