From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: make the NixOS tests for openssh test the actual derivation being built
Date: Fri, 10 Oct 2025 16:17:56 +0000
Message-ID: <450716.c3391017823@nixpkgs.nixlore.dev>
In-Reply-To: <450716@nixpkgs.nixlore.dev>
References: <450716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450716#issuecomment-3391017823
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450716 --package openssh_hpnWithKerberos.tests --package openssh_hpn.tests --package openssh_gssapi.tests --package openssh.tests`
Commit: `3ba43bda1d574f441500c2b4d89d00c5e61d5e86`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- openssh_gssapi.tests.openssh
- openssh_hpn.tests.openssh
- openssh_hpnWithKerberos.tests.openssh

  :white_check_mark: 10 packages built:

- openssh.tests.borgbackup-integration
- openssh.tests.initrd-network-openssh
- openssh.tests.nixosTest
- openssh.tests.openssh
- openssh_gssapi.tests.borgbackup-integration
- openssh_gssapi.tests.nixosTest
- openssh_hpn.tests.borgbackup-integration
- openssh_hpn.tests.nixosTest
- openssh_hpnWithKerberos.tests.borgbackup-integration
- openssh_hpnWithKerberos.tests.nixosTest

---

Error logs: `x86_64-linux`

openssh_gssapi.tests.openssh
<pre>sftp timeout
Connection closed
sftp irrelevant timeout
ok channel timeout
run test connection-timeout.sh ...
no timeout
timeout
session inhibits timeout
timeout after session
timeout with listeners
ok unused connection timeout
run test match-subsystem.sh ...
ok sshd_config match subsystem
run test agent-pkcs11-restrict.sh ...
unrestricted keys
Could not add card &quot;/nix/store/ac0m1sasrpgv44lnzqnjizj4ks24x8md-softhsm-2.6.1/lib/softhsm/libsofthsm2.so&quot;: agent refused operation
FATAL: failed to add keys
make[1]: *** [Makefile:239: t-exec] Error 1
make[1]: Leaving directory &#x27;/build/openssh-10.1p1/regress&#x27;
make: *** [Makefile:787: t-exec] Error 2</pre>
