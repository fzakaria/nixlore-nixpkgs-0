From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: 0.6.0 -> 0.7.1
Date: Wed, 04 Mar 2026 00:46:42 +0000
Message-ID: <427320.c3994495786@nixpkgs.nixlore.dev>
In-Reply-To: <427320@nixpkgs.nixlore.dev>
References: <427320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427320#issuecomment-3994495786
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427320`
Commit: [`37e767f683ab31908ee62555d205ba0c41c541f2`](https://github.com/NixOS/nixpkgs/commit/37e767f683ab31908ee62555d205ba0c41c541f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37e767f683ab31908ee62555d205ba0c41c541f2..pull/427320/head))
Merge: [`810488332c024a1ae687ce865f62732ad5382a0d`](https://github.com/NixOS/nixpkgs/commit/810488332c024a1ae687ce865f62732ad5382a0d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22648592880

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- electron-cash
- electron-cash.dist
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- opshin
- opshin.dist
- python313Packages.bip-utils
- python313Packages.bip-utils.dist
- python314Packages.bip-utils
- python314Packages.bip-utils.dist
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 19 packages failed to build:

- basicswap
- basicswap.dist
- blockstream-electrs
- haskellPackages.haskoin-core
- haskellPackages.haskoin-core.doc
- haskellPackages.haskoin-node
- haskellPackages.haskoin-node.doc
- haskellPackages.haskoin-store
- haskellPackages.haskoin-store-data
- haskellPackages.haskoin-store-data.doc
- haskellPackages.haskoin-store.doc
- haskellPackages.haskoin-wallet
- haskellPackages.haskoin-wallet.doc
- haskellPackages.secp256k1-haskell
- haskellPackages.secp256k1-haskell.doc
- haskellPackages.web3-tools
- haskellPackages.web3-tools.doc
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

  :white_check_mark: 56 packages built:

- electrum
- electrum.dist
- emiluaPlugins.secp256k1
- haskellPackages.hevm
- jami
- ocamlPackages.secp256k1 (ocamlPackages_latest.secp256k1)
- python313Packages.bip32
- python313Packages.bip32.dist
- python313Packages.coincurve
- python313Packages.coincurve.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python313Packages.electrum-ecc
- python313Packages.electrum-ecc.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.ledger-bitcoin
- python313Packages.ledger-bitcoin.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.python-secp256k1-cardano
- python313Packages.python-secp256k1-cardano.dist
- python313Packages.secp256k1
- python313Packages.secp256k1.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist
- python314Packages.bip32
- python314Packages.bip32.dist
- python314Packages.coincurve
- python314Packages.coincurve.dist
- python314Packages.electrum-ecc
- python314Packages.electrum-ecc.dist
- python314Packages.eth-account
- python314Packages.eth-account.dist
- python314Packages.eth-keyfile
- python314Packages.eth-keyfile.dist
- python314Packages.eth-keys
- python314Packages.eth-keys.dist
- python314Packages.ledger-bitcoin
- python314Packages.ledger-bitcoin.dist
- python314Packages.python-secp256k1-cardano
- python314Packages.python-secp256k1-cardano.dist
- python314Packages.secp256k1
- python314Packages.secp256k1.dist
- secp256k1
- strfry
- tests.pkg-config.defaultPkgConfigPackages.libsecp256k1
- zeronet-conservancy

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.17 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (11830) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.99s

error: test failed, to rerun pass `--test electrum`</pre>

haskellPackages.secp256k1-haskell
<pre>[1 of 4] Compiling Crypto.Secp256k1.InternalSpec ( test/Crypto/Secp256k1/InternalSpec.hs, dist/build/spec/spec-tmp/Crypto/Secp256k1/InternalSpec.o )
[2 of 4] Compiling Crypto.Secp256k1Spec ( test/Crypto/Secp256k1Spec.hs, dist/build/spec/spec-tmp/Crypto/Secp256k1Spec.o )
[3 of 4] Compiling Main             ( test/Spec.hs, dist/build/spec/spec-tmp/Main.o )
[4 of 4] Compiling Paths_secp256k1_haskell ( dist/build/spec/autogen/Paths_secp256k1_haskell.hs, dist/build/spec/spec-tmp/Paths_secp256k1_haskell.o )
[5 of 5] Linking dist/build/spec/spec
dist/build/spec/spec-tmp/Crypto/Secp256k1/InternalSpec.o(.text..Lsd0h_info+0x129): error: undefined reference to &#x27;secp256k1_ec_privkey_tweak_add&#x27;
dist/build/spec/spec-tmp/Crypto/Secp256k1/InternalSpec.o(.text..Lsd3w_info+0x129): error: undefined reference to &#x27;secp256k1_ec_privkey_tweak_mul&#x27;
/build/secp256k1-haskell-1.4.6/dist/build/libHSsecp256k1-haskell-1.4.6-46ZV1W1EwbkEFwOyTmSKKp.a(Base.o)(.text..LsfnM_info+0xbd): error: undefined reference to &#x27;secp256k1_ec_privkey_tweak_add&#x27;
/build/secp256k1-haskell-1.4.6/dist/build/libHSsecp256k1-haskell-1.4.6-46ZV1W1EwbkEFwOyTmSKKp.a(Base.o)(.text..LsfoC_info+0xbd): error: undefined reference to &#x27;secp256k1_ec_privkey_tweak_mul&#x27;
/build/secp256k1-haskell-1.4.6/dist/build/libHSsecp256k1-haskell-1.4.6-46ZV1W1EwbkEFwOyTmSKKp.a(Base.o)(.text..Lsfrg_info+0xa9): error: undefined reference to &#x27;secp256k1_ec_privkey_negate&#x27;
collect2: error: ld returned 1 exit status
ghc-9.10.3: `cc&#x27; failed in phase `Linker&#x27;. (Exit code: 1)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:308:12 in exceptions-0.10.9-0ea3:Control.Monad.Catch
  throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:797:84 in exceptions-0.10.9-0ea3:Control.Monad.Catch
  onException, called at compiler/GHC/Driver/Make.hs:2983:23 in ghc-9.10.3-1e5d:GHC.Driver.Make

</pre>

---
### `aarch64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- electron-cash
- electron-cash.dist
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- opshin
- opshin.dist
- python313Packages.bip-utils
- python313Packages.bip-utils.dist
- python314Packages.bip-utils
- python314Packages.bip-utils.dist
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 16 packages failed to build:

- haskellPackages.haskoin-core
- haskellPackages.haskoin-core.doc
- haskellPackages.haskoin-node
- haskellPackages.haskoin-node.doc
- haskellPackages.haskoin-store
- haskellPackages.haskoin-store-data
- haskellPackages.haskoin-store-data.doc
- haskellPackages.haskoin-store.doc
- haskellPackages.haskoin-wallet
- haskellPackages.haskoin-wallet.doc
- haskellPackages.secp256k1-haskell
- haskellPackages.secp256k1-haskell.doc
- haskellPackages.web3-tools
- haskellPackages.web3-tools.doc
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

  :white_check_mark: 56 packages built:

- electrum
- electrum.dist
- emiluaPlugins.secp256k1
- haskellPackages.hevm
- jami
- ocamlPackages.secp256k1 (ocamlPackages_latest.secp256k1)
- python313Packages.bip32
- python313Packages.bip32.dist
- python313Packages.coincurve
- python313Packages.coincurve.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python313Packages.electrum-ecc
- python313Packages.electrum-ecc.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.ledger-bitcoin
- python313Packages.ledger-bitcoin.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.python-secp256k1-cardano
- python313Packages.python-secp256k1-cardano.dist
- python313Packages.secp256k1
- python313Packages.secp256k1.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist
- python314Packages.bip32
- python314Packages.bip32.dist
- python314Packages.coincurve
- python314Packages.coincurve.dist
- python314Packages.electrum-ecc
- python314Packages.electrum-ecc.dist
- python314Packages.eth-account
- python314Packages.eth-account.dist
- python314Packages.eth-keyfile
- python314Packages.eth-keyfile.dist
- python314Packages.eth-keys
- python314Packages.eth-keys.dist
- python314Packages.ledger-bitcoin
- python314Packages.ledger-bitcoin.dist
- python314Packages.python-secp256k1-cardano
- python314Packages.python-secp256k1-cardano.dist
- python314Packages.secp256k1
- python314Packages.secp256k1.dist
- secp256k1
- strfry
- tests.pkg-config.defaultPkgConfigPackages.libsecp256k1
- zeronet-conservancy

---

Error logs: `aarch64-linux`

haskellPackages.secp256k1-haskell
<pre>[1 of 4] Compiling Crypto.Secp256k1.InternalSpec ( test/Crypto/Secp256k1/InternalSpec.hs, dist/build/spec/spec-tmp/Crypto/Secp256k1/InternalSpec.o )
[2 of 4] Compiling Crypto.Secp256k1Spec ( test/Crypto/Secp256k1Spec.hs, dist/build/spec/spec-tmp/Crypto/Secp256k1Spec.o )
[3 of 4] Compiling Main             ( test/Spec.hs, dist/build/spec/spec-tmp/Main.o )
[4 of 4] Compiling Paths_secp256k1_haskell ( dist/build/spec/autogen/Paths_secp256k1_haskell.hs, dist/build/spec/spec-tmp/Paths_secp256k1_haskell.o )
[5 of 5] Linking dist/build/spec/spec
dist/build/spec/spec-tmp/Crypto/Secp256k1/InternalSpec.o(.text..LseYH_info+0x160): error: undefined reference to &#x27;secp256k1_ec_privkey_tweak_add&#x27;
dist/build/spec/spec-tmp/Crypto/Secp256k1/InternalSpec.o(.text..Lsf2A_info+0x160): error: undefined reference to &#x27;secp256k1_ec_privkey_tweak_mul&#x27;
/build/secp256k1-haskell-1.4.6/dist/build/libHSsecp256k1-haskell-1.4.6-6NLZu286YA27ktBkCcTxkf.a(Base.o)(.text..LsfKY_info+0xe0): error: undefined reference to &#x27;secp256k1_ec_privkey_tweak_add&#x27;
/build/secp256k1-haskell-1.4.6/dist/build/libHSsecp256k1-haskell-1.4.6-6NLZu286YA27ktBkCcTxkf.a(Base.o)(.text..LsfLO_info+0xe0): error: undefined reference to &#x27;secp256k1_ec_privkey_tweak_mul&#x27;
/build/secp256k1-haskell-1.4.6/dist/build/libHSsecp256k1-haskell-1.4.6-6NLZu286YA27ktBkCcTxkf.a(Base.o)(.text..LsfOs_info+0xd0): error: undefined reference to &#x27;secp256k1_ec_privkey_negate&#x27;
collect2: error: ld returned 1 exit status
ghc-9.10.3: `cc&#x27; failed in phase `Linker&#x27;. (Exit code: 1)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:308:12 in exceptions-0.10.9-f425:Control.Monad.Catch
  throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:797:84 in exceptions-0.10.9-f425:Control.Monad.Catch
  onException, called at compiler/GHC/Driver/Make.hs:2983:23 in ghc-9.10.3-32c2:GHC.Driver.Make

</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 13 packages marked as broken and skipped:

- electron-cash
- electron-cash.dist
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- opshin
- opshin.dist
- python313Packages.bip-utils
- python313Packages.bip-utils.dist
- python314Packages.bip-utils
- python314Packages.bip-utils.dist
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 18 packages failed to build:

- electrum
- electrum.dist
- haskellPackages.haskoin-core
- haskellPackages.haskoin-core.doc
- haskellPackages.haskoin-node
- haskellPackages.haskoin-node.doc
- haskellPackages.haskoin-store
- haskellPackages.haskoin-store-data
- haskellPackages.haskoin-store-data.doc
- haskellPackages.haskoin-store.doc
- haskellPackages.haskoin-wallet
- haskellPackages.haskoin-wallet.doc
- haskellPackages.secp256k1-haskell
- haskellPackages.secp256k1-haskell.doc
- haskellPackages.web3-tools
- haskellPackages.web3-tools.doc
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

  :white_check_mark: 51 packages built:

- haskellPackages.hevm
- ocamlPackages.secp256k1 (ocamlPackages_latest.secp256k1)
- python313Packages.bip32
- python313Packages.bip32.dist
- python313Packages.coincurve
- python313Packages.coincurve.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python313Packages.electrum-ecc
- python313Packages.electrum-ecc.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.ledger-bitcoin
- python313Packages.ledger-bitcoin.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.python-secp256k1-cardano
- python313Packages.python-secp256k1-cardano.dist
- python313Packages.secp256k1
- python313Packages.secp256k1.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist
- python314Packages.bip32
- python314Packages.bip32.dist
- python314Packages.coincurve
- python314Packages.coincurve.dist
- python314Packages.electrum-ecc
- python314Packages.electrum-ecc.dist
- python314Packages.eth-account
- python314Packages.eth-account.dist
- python314Packages.eth-keyfile
- python314Packages.eth-keyfile.dist
- python314Packages.eth-keys
- python314Packages.eth-keys.dist
- python314Packages.ledger-bitcoin
- python314Packages.ledger-bitcoin.dist
- python314Packages.python-secp256k1-cardano
- python314Packages.python-secp256k1-cardano.dist
- python314Packages.secp256k1
- python314Packages.secp256k1.dist
- secp256k1
- tests.pkg-config.defaultPkgConfigPackages.libsecp256k1
- zeronet-conservancy

---

Error logs: `aarch64-darwin`

electrum
<pre>FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_multisig_wallet_2of2_createseed_cosigner2hasmasterkey - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_multisig_wallet_3of6_haveseed_passphrase__cs2hasbip39__cs3zpub__cs4trezor__cs5seedandpassphrase__cs6zprv - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_createseed - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_createseed_passphrase - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_have_master_key - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_bip39 - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_bip39_passphrase - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_electrum - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_electrum_oldseed - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_electrum_oldseed_in_hex_format - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_electrum_oldseed_passphrase - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_electrum_passphrase - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_slip39 - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_haveseed_slip39_passphrase - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_create_standard_wallet_trezor - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_set_password_and_encrypt_file - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_set_password_but_dont_encrypt_file - Exception: timed out waiting for test_lock
FAILED tests/test_wizard.py::WalletWizardTestCase::test_unlock_hw_trezor - Exception: timed out waiting for test_lock
FAILED tests/test_x509.py::TestX509::test_generalizedtime - Exception: timed out waiting for test_lock
============ 734 failed, 180 passed, 5 skipped in 158.09s (0:02:38) ============</pre>

haskellPackages.secp256k1-haskell
<pre>    serialize secret key [✔]
      +++ OK, passed 100 tests.
    shows and reads secret key [✔]
      +++ OK, passed 100 tests.
    shows and reads tweak [✔]
      +++ OK, passed 100 tests.
    shows and reads message [✔]
      +++ OK, passed 100 tests.
    shows and reads public key [✔]
      +++ OK, passed 100 tests.
    reads secret key from string [✔]
      +++ OK, passed 100 tests.
    reads message from string [✔]
      +++ OK, passed 100 tests.
    reads tweak from string [✔]
      +++ OK, passed 100 tests.
  tweaks
Test suite spec: FAIL
Test suite logged to: dist/test/secp256k1-haskell-1.4.6-spec.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>
