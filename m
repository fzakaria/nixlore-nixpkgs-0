From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: fix cross build
Date: Sat, 01 Aug 2026 22:33:17 +0000
Message-ID: <542539.c5153763601@nixpkgs.nixlore.dev>
In-Reply-To: <542539@nixpkgs.nixlore.dev>
References: <542539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542539#issuecomment-5153763601
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542539 --checkout base --pkgs=pkgsCross.raspberryPi --package mbedtls_4`
Commit: `4f116ee1e497d1b2f09195a75739ac974a66d8e6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCross.raspberryPi.mbedtls_4

---

pkgsCross.raspberryPi.mbedtls_4
<pre>                      c2pread, c2pwrite,
                      ^^^^^^^^^^^^^^^^^^
                      errread, errwrite)
                      ^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/subprocess.py&quot;, line 1819, in _posix_spawn
    self.pid = os.posix_spawn(executable, args, env, **kwargs)
               ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 8] Exec format error: &#x27;/build/tmp--dcscftlm&#x27;
[311/869] Generating test_suite_config.tls_combinations.c
[312/869] Generating test_suite_debug.c
[313/869] Generating test_suite_constant_time_hmac.c
[314/869] Generating test_suite_config.mbedtls_boolean.c
[315/869] Generating test_suite_bignum_mod.generated.c
[316/869] Generating test_suite_bignum_mod_raw.generated.c
[317/869] Building C object tf-psa-crypto/programs/test/CMakeFiles/benchmark.dir/benchmark.c.o
[318/869] Building C object tf-psa-crypto/tests/CMakeFiles/test_suite_config.psa_boolean.dir/test_suite_config.psa_boolean.c.o
[319/869] Generating test_suite_bignum_core.generated.c
[320/869] Building C object tf-psa-crypto/programs/psa/CMakeFiles/psa_constant_names.dir/psa_constant_names.c.o
[321/869] Building C object tf-psa-crypto/tests/CMakeFiles/test_suite_ecp.generated.dir/test_suite_ecp.generated.c.o
ninja: build stopped: subcommand failed.</pre>
