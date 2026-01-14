From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Wed, 14 Jan 2026 08:16:34 +0000
Message-ID: <479934.c3748350219@nixpkgs.nixlore.dev>
In-Reply-To: <479934@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#issuecomment-3748350219
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479934`
Commit: [`393e901437caa3cbc7753471b8f5e4c7168f1c7b`](https://github.com/NixOS/nixpkgs/commit/393e901437caa3cbc7753471b8f5e4c7168f1c7b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/393e901437caa3cbc7753471b8f5e4c7168f1c7b..pull/479934/head))
Merge: [`6a038dd39118d2ef1a4d75b240ee7e8543320b50`](https://github.com/NixOS/nixpkgs/commit/6a038dd39118d2ef1a4d75b240ee7e8543320b50)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/20984743938

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 5 packages built:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 4 packages built:

- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

Error logs: `aarch64-linux`

tests.devShellTools.nixos
<pre>docker # Creating layer 55 from paths: [&#x27;/nix/store/sbbffcm8ad1linmjywplw55n26baj2mz-readline-8.3p1&#x27;]
docker # Creating layer 56 from paths: [&#x27;/nix/store/59aknb3vsvalvrk4229phnj2rpygblz8-file-5.45&#x27;]
docker # Creating layer 57 from paths: [&#x27;/nix/store/h4qhxh7vwmxgy6w05g0xsf6r1bfi9vga-gcc-15.2.0-lib&#x27;]
docker # Creating layer 58 from paths: [&#x27;/nix/store/g89117ncqs6v3zz93kan4p4g7w21z07r-patchelf-0.15.2&#x27;]
docker # Creating layer 59 from paths: [&#x27;/nix/store/1qhz8fshzn41sk26pyvc30cpg7b837cf-gmp-with-cxx-6.3.0&#x27;]
docker # Creating layer 60 from paths: [&#x27;/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev&#x27;]
docker # Creating layer 61 from paths: [&#x27;/nix/store/843ahdalwl120986c7ilk5q1c47biyap-coreutils-9.8&#x27;]
docker # Creating layer 62 from paths: [&#x27;/nix/store/rlgii39vy2cp7y4rgxz6l0bl7115nk7a-bash-interactive-5.3p3&#x27;]
docker # Creating layer 63 from paths: [&#x27;/nix/store/hv6gcw97kwplq9xv7k7yhlvc045lfx3b-diffutils-3.12&#x27;]
docker # Creating layer 64 from paths: [&#x27;/nix/store/wzvrzvqd1b1agqw9wfpi2gl3xsg5vvzp-findutils-4.10.0&#x27;]
docker # Creating layer 65 from paths: [&#x27;/nix/store/nlxa1ass5flbb1kc0ixcfi8pkv11rc4c-nix-shell-rc&#x27;]
docker # Creating layer 66 from paths: [&#x27;/nix/store/znvh67v02h7ql04r37kc3rj6935a66v8-binutils-2.44&#x27;]
docker # Creating layer 67 from paths: [&#x27;/nix/store/2lhdrjxy65h7fl184q4751lgqzhqrsa2-binutils-wrapper-2.44&#x27;]
docker # Creating layer 68 from paths: [&#x27;/nix/store/sbfrl6127w424l34lsq0lzryibq1226j-gcc-15.2.0&#x27;]
timeout reached; test terminating...
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
vde_switch: EOF on stdin, cleaning up and exiting
Terminated                 /nix/store/44m8msqzwfp906mw2xcxj7f1gdqf7mzz-nixos-test-driver-docker-tools-nix-shell/bin/nixos-test-driver -o $out</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- nixosTests.simple

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- nixosTests.simple
