From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: install the provided agent skill
Date: Thu, 22 Oct 2026 15:03:00 +0000
Message-ID: <575896.c6343977966@nixpkgs.nixlore.dev>
In-Reply-To: <575896@nixpkgs.nixlore.dev>
References: <575896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575896#issuecomment-6343977966
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575896`
Commit: `a8da2d52c632e92afb97872d15e6b57bf9224107`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- sshd-openpgp-auth

  ✅ 60 packages built:

- aba
- catppuccin-sddm
- cosmic-app-library
- cosmic-edit
- cosmic-ext-applet-minimon
- cosmic-bg
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-applet-external-monitor-brightness
- cosmic-files
- android-mic
- cosmic-icons
- cosmic-comp
- cosmic-initial-setup
- cosmic-launcher
- cosmic-ext-applet-privacy-indicator
- cosmic-notifications
- cosmic-osd
- cosmic-osk
- cosmic-panel
- cosmic-ext-applet-caffeine
- cosmic-randr
- cosmic-design-demo
- cosmic-applets
- cosmic-session
- cosmic-settings
- cosmic-ext-applet-weather
- cosmic-reader
- cosmic-player
- cosmic-viewer
- cosmic-idle
- enroll
- cosmic-term
- cosmic-monitor
- cosmic-workspaces-epoch
- just
- catppuccin-cursors
- libcosmicAppHook
- cosmic-store
- cosmic-ext-applet-mare-player
- kabeljau
- cosmic-ext-tweaks
- cosmic-greeter
- miro
- examine
- pop-launcher
- quick-webapps
- tasks
- cosmic-settings-daemon
- ssh-openpgp-auth
- onagre
- oboete
- forecast
- xdg-desktop-portal-cosmic
- turnon
- cosmic-screenshot
- rofi-games
- open-scq30
- find-billy

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- sshd-openpgp-auth

  ✅ 60 packages built:

- aba
- cosmic-app-library
- cosmic-applets
- cosmic-ext-applet-minimon
- cosmic-ext-applet-mare-player
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-weather
- cosmic-ext-applet-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-ext-applet-sysinfo
- cosmic-icons
- cosmic-ext-applet-caffeine
- cosmic-idle
- cosmic-design-demo
- cosmic-ext-applet-external-monitor-brightness
- cosmic-comp
- cosmic-edit
- cosmic-osk
- cosmic-notifications
- cosmic-monitor
- cosmic-randr
- cosmic-panel
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-initial-setup
- cosmic-osd
- cosmic-term
- cosmic-greeter
- cosmic-bg
- cosmic-launcher
- examine
- catppuccin-sddm
- enroll
- just
- cosmic-workspaces-epoch
- libcosmicAppHook
- miro
- oboete
- kabeljau
- cosmic-store
- pop-launcher
- open-scq30
- android-mic
- cosmic-reader
- ssh-openpgp-auth
- find-billy
- turnon
- forecast
- cosmic-player
- tasks
- quick-webapps
- cosmic-viewer
- xdg-desktop-portal-cosmic
- rofi-games
- onagre
- catppuccin-cursors
- cosmic-settings-daemon

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- sshd-openpgp-auth

  ✅ 4 packages built:

- aba
- just
- ssh-openpgp-auth
- kabeljau

---

sshd-openpgp-auth
<pre>public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_rsa_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;F41255B3A7F0AE4D10CC8F50DFA40B72F7154FF8&quot;), creation_time: 1792676545, pk_algo: RSAEncryptSign, mpis: RSA { e: 17 bits: 0100 01, n: 3072 bits: E46C A65E 00C8 DB80 1052 F3A3 E879 CE67 09FE A219 D86A 4630 31E4 8F13 8A97 E3AE 719A 6BB6 1D44 DEC8 7F9B 45BF C2D9 17AD 2B04 ADF9 B64D F2EB 2471 60DB C4C3 C43D A7CA 158F CB49 1DD8 0CD0 2697 F201 DDDF FB2D 0024 C92D 4AB7 8E2B A669 1D37 A5C6 10C7 D936 602B DD9D 422A E30A 5CC5 511B E4F6 D6FE E58C 7270 7BEC 692B B435 2644 FC93 A3CF A2B4 31BF F117 B60E E3A8 917F 64A8 372D A8BA 2B8D 30C0 1CCD 2033 65F3 C476 5CC5 28CC E42C 368B 0696 8A63 2A43 B1C7 991E 17A5 6B28 1348 A382 16AC BF38 BCE0 987F 59BB EC5A 9E14 6D7A EDA3 BCA5 946A DD41 182D 7EC6 BFF7 00EF 5B20 24C2 73EE 25BA 54F8 0593 7709 67F7 35D9 1595 869D 2ACE 625D 69C1 E4AD A035 DB84 A192 F44D 19A4 F2F8 E066 4F85 67B3 C11E 8341 4634 96FB C41A 4B06 E449 1C70 FA5F F499 B225 9F19 C8F4 9064 DBDF 3746 859B B6DE DA9A 7CF1 F21C 8601 867C CFD2 0A9C B105 5FC5 D2E3 FF61 DCE7 2F5F D922 B81C 1F8E FC87 42D8 BEA3 3DB4 9613 EBE2 2964 B4CB 5226 74E6 F3FB 4EEB B715 40FE C312 FDE0 D49B 6764 9622 D335 7383 0734 2D05 0F0B }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_ed25519_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;697A4F7C52CB5E0E62F44A93BC7ADB3C3492CD10&quot;), creation_time: 1792676545, pk_algo: EdDSA, mpis: EdDSA { curve: Ed25519, q: 263 bits: 4040 CE65 E5EF 440F 3654 93D9 34A9 3DCE DEDA 533D D399 0DBB E262 C417 CF07 BE05 C0 }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_ecdsa_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;2BB7327CDCCE942FD6553BCC83194758EBEF30AE&quot;), creation_time: 1792676545, pk_algo: ECDSA, mpis: ECDSA { curve: NistP256, q: 515 bits: 04E6 DFB5 7394 CF59 A7F2 78B0 1C1E F093 F182 D8EE D73F 2C46 0731 5E83 1911 352E FE20 89DD 4FB1 59E1 6F8F 9255 60B1 9275 2E0C DC9A E4F1 4D17 A55F 823C 00C5 B1F9 78 }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_mldsa44_ed25519_key.pub
Err(SshKey(Encoding(Label(LabelError { label: &quot;ssh-mldsa44-ed25519&quot; }))))

thread &#x27;test_create_subkey_from_ssh_host_key&#x27; (4750) panicked at sshd-openpgp-auth/tests/import_ssh_hostkeys.rs:46:9:
assertion failed: subkey.is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_create_subkey_from_ssh_host_key

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.50s

error: test failed, to rerun pass `--test import_ssh_hostkeys`</pre>

---

sshd-openpgp-auth
<pre>public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_ecdsa_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;114C25BF74B2D98D17AB082016DEA1E39898E568&quot;), creation_time: 1792676772, pk_algo: ECDSA, mpis: ECDSA { curve: NistP256, q: 515 bits: 04D1 5374 74B0 C4D4 B7DF 7BB5 C8AF C400 6B9F AFA9 1F3E 3F0F 63F8 B3BE 6F0A 275D 1C29 E589 801D 9EAB 6D2D BE48 8507 2D37 F0E5 74E8 5585 45F1 2DBE F679 096F 98C8 89 }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_ed25519_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;0249C69AC7E86147634E14F55693D7B7FDCBBB44&quot;), creation_time: 1792676772, pk_algo: EdDSA, mpis: EdDSA { curve: Ed25519, q: 263 bits: 40E7 1E9A 9264 AE22 C30F 720B 586E 5C3A 36DB 394F 9022 1874 D3A2 4C10 525A C352 6D }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_rsa_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;452B47EDF95142157666BBDE96905C1E1E8369AA&quot;), creation_time: 1792676772, pk_algo: RSAEncryptSign, mpis: RSA { e: 17 bits: 0100 01, n: 3072 bits: AE9A 5DC1 E75B CEC6 1A58 65CE FCAB 836F 3A0F 04CA C8D4 02AE 7E34 7766 6F7D 1495 BF71 3AD4 35C4 3888 FDD6 1FD9 836A 9C2F 885A F7C8 D396 BD00 508D 0CD3 1314 6FC5 172B 2C21 70E7 5640 C284 5FF5 C1CE 96C7 9F24 DE55 4BA5 DC90 E9AA 7AD9 497D B9A4 74DC 1538 60EC BD4C 8AEA 9407 2932 73BF 4444 A77D 560E B64D E358 CC7F 0DB8 FAEA 23DB 3F21 54E4 9EEF B1D2 FEC4 9689 BDD1 49D7 FF72 50D7 58C0 AC75 7DE1 0F9D 0333 F2E9 326E 8D31 6622 E00E 0E52 7414 B813 2A25 E330 3A30 836A B159 2E46 3D14 4D3A 2DB6 52BC 1925 CD98 5753 7CF7 1BD7 EF0B 5D60 E8CA 4EF5 27C6 EE4D 83FF 6675 6087 FC83 989E DB4F 946D C71B 2E82 51BD BF6C 9E33 80EF E763 3C4F D572 7DEF 0347 68E0 F464 E8D9 47E1 FA36 F46C 207E D21F 037F 9AB7 0C40 0E2D 872A FAB3 B51B 2C05 929A 62DE 7DCC A27F 86EF E5E5 2532 6E15 8B43 1151 ADCB 8499 79CA 7000 452C 36AA BE04 A210 4534 6728 A33E 456F C388 A5B0 56E2 66BA EAA4 60E3 10B3 2ECB F79D B24E 4BF8 667E 397C 1D9E 34BD 6115 1B95 7DF1 8CB7 4AE7 FBF7 FC0D F4D7 4F01 6AF7 F30F DA2B }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_mldsa44_ed25519_key.pub
Err(SshKey(Encoding(Label(LabelError { label: &quot;ssh-mldsa44-ed25519&quot; }))))

thread &#x27;test_create_subkey_from_ssh_host_key&#x27; (4716) panicked at sshd-openpgp-auth/tests/import_ssh_hostkeys.rs:46:9:
assertion failed: subkey.is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_create_subkey_from_ssh_host_key

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.81s

error: test failed, to rerun pass `--test import_ssh_hostkeys`</pre>

---

sshd-openpgp-auth
<pre>test test_get_public_ssh_host_keys_succeeds ... ok
test test_attach_subkeys_to_cert ... ok

failures:

---- test_create_subkey_from_ssh_host_key stdout ----
public key: /nix/var/nix/builds/nix-60046-2297807740/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_mldsa44_ed25519_key.pub
Err(SshKey(Encoding(Label(LabelError { label: &quot;ssh-mldsa44-ed25519&quot; }))))

thread &#x27;test_create_subkey_from_ssh_host_key&#x27; (19094948) panicked at sshd-openpgp-auth/tests/import_ssh_hostkeys.rs:46:9:
assertion failed: subkey.is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_create_subkey_from_ssh_host_key

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.20s

error: test failed, to rerun pass `--test import_ssh_hostkeys`</pre>
