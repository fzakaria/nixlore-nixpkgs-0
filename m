From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: split out dev and man outputs
Date: Mon, 13 Oct 2025 19:54:20 +0000
Message-ID: <450868.c3398875343@nixpkgs.nixlore.dev>
In-Reply-To: <450868@nixpkgs.nixlore.dev>
References: <450868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450868#issuecomment-3398875343
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450868 --package openssh.tests --package openssh`
Commit: `564cc0e82797463f0830346df36dc0743f30cd01`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- openssh.tests.openssh
- openssh.tests.openssh.dev (openssh.tests.openssh.dev.dev, openssh.tests.openssh.dev.man)
- openssh.tests.openssh.man (openssh.tests.openssh.man.dev, openssh.tests.openssh.man.man)

  :white_check_mark: 6 packages built:

- openssh
- openssh.dev (openssh.dev.dev, openssh.dev.man)
- openssh.man (openssh.man.dev, openssh.man.man)
- openssh.tests.borgbackup-integration
- openssh.tests.initrd-network-openssh
- openssh.tests.nixosTest

---

Error logs: `x86_64-linux`

openssh.tests.openssh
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
Could not add card &quot;/nix/store/g1fvd4g2pzh1zc136268jahl7x212f9r-softhsm-2.6.1/lib/softhsm/libsofthsm2.so&quot;: agent refused operation
FATAL: failed to add keys
make[1]: *** [Makefile:239: t-exec] Error 1
make[1]: Leaving directory &#x27;/build/openssh-10.2p1/regress&#x27;
make: *** [Makefile:787: t-exec] Error 2</pre>
