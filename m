From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Sun, 22 Mar 2026 18:53:42 +0000
Message-ID: <499612.c4106781156@nixpkgs.nixlore.dev>
In-Reply-To: <499612@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#issuecomment-4106781156
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499612 -p stirling-pdf -p stirling-pdf.passthru.tests`
Commit: [`502d4d6d09544dccc62b19f35ad4ace7fee873f5`](https://github.com/NixOS/nixpkgs/commit/502d4d6d09544dccc62b19f35ad4ace7fee873f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/502d4d6d09544dccc62b19f35ad4ace7fee873f5..pull/499612/head))
Merge: [`8435da89b8d88b2d55d6e871f6649d0474d2339a`](https://github.com/NixOS/nixpkgs/commit/8435da89b8d88b2d55d6e871f6649d0474d2339a)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23409485364

---
### `x86_64-linux`

  :x: 1 package failed to build:

- stirling-pdf.passthru.tests.stirling-pdf

  :white_check_mark: 1 package built:

- stirling-pdf

---

Error logs: `x86_64-linux`

stirling-pdf.passthru.tests.stirling-pdf
<pre>client # [  183.443632] cage[936]: [2026-03-22][18:48:24][app_lib::commands::connection][INFO] Connection mode saved successfully
client # [  186.876610] cage[936]: 📂 Returning and clearing 0 opened file(s)
client # [  187.314556] cage[936]: 🔍 Checking if app is default PDF handler
server # [  315.391227] Stirling-PDF[593]: 18:48:32.025 [jetty-51] INFO  s.s.p.security.service.MfaService - MFA required for user admin: false
server # [  316.082254] Stirling-PDF[593]: 18:48:32.713 [jetty-70] INFO  s.s.p.s.UserLicenseSettingsService - License check result: type=NORMAL, requiresPaid=true, hasPaid=false
server # [  316.131300] Stirling-PDF[593]: 18:48:32.767 [jetty-70] INFO  s.s.p.s.UserLicenseSettingsService - License check result: type=NORMAL, requiresPaid=true, hasPaid=false
server # [  316.411478] Stirling-PDF[593]: 18:48:33.047 [jetty-51] INFO  s.s.p.s.UserLicenseSettingsService - License check result: type=NORMAL, requiresPaid=true, hasPaid=false
server # [  316.460754] Stirling-PDF[593]: 18:48:33.097 [jetty-51] INFO  s.s.p.s.UserLicenseSettingsService - License check result: type=NORMAL, requiresPaid=true, hasPaid=false
client # [  329.314942] systemd[833]: Created slice User Background Tasks Slice.
client # [  329.330315] systemd[833]: Starting Cleanup of User&#x27;s Temporary Files and Directories...
client # [  329.414383] systemd[833]: Finished Cleanup of User&#x27;s Temporary Files and Directories.
timeout reached; test terminating...
kill QemuMachine (pid 37)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 10)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
vde_switch: EOF on stdin, cleaning up and exiting
Terminated                 /nix/store/cnj4a4l9x3viiqhjwvf0zjvnd3qf2mxb-nixos-test-driver-stirling-pdf/bin/nixos-test-driver -o $out</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- stirling-pdf.passthru.tests.stirling-pdf

  :white_check_mark: 1 package built:

- stirling-pdf

---

Error logs: `aarch64-linux`

stirling-pdf.passthru.tests.stirling-pdf
<pre>server # [  263.677430] systemd[1]: Starting Virtual Console Setup...
server # [  269.311462] systemd[1]: Finished Virtual Console Setup.
server # [  270.172789] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
server # [  273.550857] systemd-logind[630]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
server # [  287.994745] Stirling-PDF[612]:  ____ _____ ___ ____  _     ___ _   _  ____       ____  ____  _____
server # [  288.002388] Stirling-PDF[612]: / ___|_   _|_ _|  _ \| |   |_ _| \ | |/ ___|     |  _ \|  _ \|  ___|
server # [  288.003412] Stirling-PDF[612]: \___ \ | |  | || |_) | |    | ||  \| | |  _ _____| |_) | | | | |_
server # [  288.008890] Stirling-PDF[612]:  ___) || |  | ||  _ &lt;| |___ | || |\  | |_| |_____|  __/| |_| |  _|
server # [  288.009997] Stirling-PDF[612]: |____/ |_| |___|_| \_\_____|___|_| \_|\____|     |_|   |____/|_|
server # [  288.010806] Stirling-PDF[612]: Powered by Spring Boot 4.0.3
server # [  292.182361] Stirling-PDF[612]: 18:42:43.343 [main] INFO  s.software.SPDF.SPDFApplication - Starting SPDFApplication v2.7.3 using Java 25.0.2 with PID 612 (/nix/store/n4gkx6iddny0nl4qc1vfwxxm0g1qyyqn-stirling-pdf-2.7.3/share/stirling-pdf/Stirling-PDF.jar started by stirling-pdf in /var/lib/private/stirling-pdf)
server # [  292.197404] Stirling-PDF[612]: 18:42:43.371 [main] INFO  s.software.SPDF.SPDFApplication - The following 1 profile is active: &quot;security&quot;
server # [  459.989546] Stirling-PDF[612]: 18:45:31.144 [main] INFO  s.s.S.config.MultipartConfiguration - Using default multipart file upload limit: 2000MB
server # [  522.730867] Stirling-PDF[612]: 18:46:33.883 [main] INFO  s.s.p.s.configuration.DatabaseConfig - Using default H2 database
timeout reached; test terminating...
kill QemuMachine (pid 10)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
vde_switch: EOF on stdin, cleaning up and exiting
Terminated                 /nix/store/swjlfmbx8jm5nc60apy5ypk8pgbgjw8w-nixos-test-driver-stirling-pdf/bin/nixos-test-driver -o $out</pre>
