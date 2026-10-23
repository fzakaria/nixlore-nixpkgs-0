From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: install the provided agent skill
Date: Fri, 23 Oct 2026 11:48:52 +0000
Message-ID: <575896.c6364179616@nixpkgs.nixlore.dev>
In-Reply-To: <575896@nixpkgs.nixlore.dev>
References: <575896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575896#issuecomment-6364179616
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575896`
Commit: `47bbca1faa8b120649b5ed55d284cf9ef08fade2`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- sshd-openpgp-auth
- nam-shub-of-enki

  ✅ 60 packages built:

- aba
- catppuccin-sddm
- catppuccin-cursors
- cosmic-ext-applet-weather
- cosmic-design-demo
- cosmic-ext-applet-workspace-icons
- cosmic-app-library
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-caffeine
- cosmic-icons
- cosmic-ext-applet-external-monitor-brightness
- cosmic-edit
- cosmic-randr
- cosmic-ext-applet-sysinfo
- cosmic-screenshot
- cosmic-files
- cosmic-settings
- cosmic-launcher
- cosmic-idle
- cosmic-bg
- cosmic-notifications
- cosmic-applets
- cosmic-ext-applet-mare-player
- cosmic-ext-applet-minimon
- cosmic-player
- enroll
- just
- cosmic-term
- libcosmicAppHook
- cosmic-viewer
- cosmic-monitor
- oboete
- cosmic-comp
- cosmic-session
- open-scq30
- quick-webapps
- cosmic-osk
- cosmic-reader
- cosmic-initial-setup
- examine
- cosmic-panel
- miro
- ssh-openpgp-auth
- kabeljau
- forecast
- cosmic-ext-calculator
- turnon
- cosmic-settings-daemon
- cosmic-osd
- cosmic-ext-tweaks
- android-mic
- cosmic-greeter
- xdg-desktop-portal-cosmic
- tasks
- cosmic-workspaces-epoch
- cosmic-store
- pop-launcher
- onagre
- find-billy
- rofi-games

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- sshd-openpgp-auth

  ✅ 61 packages built:

- aba
- cosmic-icons
- catppuccin-sddm
- cosmic-notifications
- cosmic-app-library
- cosmic-osk
- cosmic-ext-applet-workspace-icons
- cosmic-ext-applet-weather
- cosmic-randr
- cosmic-ext-applet-external-monitor-brightness
- cosmic-initial-setup
- cosmic-session
- cosmic-settings
- cosmic-ext-applet-minimon
- cosmic-launcher
- cosmic-term
- cosmic-panel
- cosmic-screenshot
- cosmic-monitor
- enroll
- cosmic-ext-applet-caffeine
- cosmic-idle
- just
- cosmic-ext-tweaks
- libcosmicAppHook
- cosmic-ext-applet-privacy-indicator
- examine
- android-mic
- cosmic-edit
- cosmic-applets
- cosmic-bg
- cosmic-osd
- forecast
- cosmic-workspaces-epoch
- cosmic-ext-applet-sysinfo
- quick-webapps
- cosmic-comp
- cosmic-design-demo
- cosmic-ext-calculator
- oboete
- cosmic-files
- kabeljau
- miro
- cosmic-viewer
- pop-launcher
- onagre
- xdg-desktop-portal-cosmic
- ssh-openpgp-auth
- cosmic-reader
- rofi-games
- open-scq30
- tasks
- cosmic-ext-applet-mare-player
- turnon
- cosmic-player
- cosmic-store
- cosmic-greeter
- find-billy
- catppuccin-cursors
- nam-shub-of-enki
- cosmic-settings-daemon

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- sshd-openpgp-auth

  ✅ 4 packages built:

- just
- aba
- ssh-openpgp-auth
- kabeljau

---

sshd-openpgp-auth
<pre>
---- test_create_subkey_from_ssh_host_key stdout ----
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_rsa_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;CCD65029ADA07F947C378FE2E9EEB02E893A6A72&quot;), creation_time: 1792746252, pk_algo: RSAEncryptSign, mpis: RSA { e: 17 bits: 0100 01, n: 3072 bits: B41D 02FC 8A91 225C ECC5 3ACB 6C17 A445 B297 E186 6DFE F187 AE4F 1A54 081C B5F7 D920 5CC3 02AC 0F90 FA67 C5EB 25BF 276F 1ED7 8A7F 3EBF FB82 60CA 7DB5 D8F1 7D73 DF76 AE60 E58D 22B7 D104 7DEC 6937 B6EC 9CBD 5216 9F7A 5E0A 2186 BD7F 263E AB2E D9B6 E489 F9AB 02ED 45FD 3216 DFC9 D7E5 CB74 BD99 1317 EB4F C3DA 107E 1414 08AF C1A2 452A 98D0 F3EC 650A 4724 8861 85B6 136A D121 7C24 085D 9533 DD4D 8211 1259 EE11 78DC 0D5E A5AF C8B2 DFC0 154D D8AC D227 AEA6 AF86 E525 9FE9 CA56 6352 B969 829B ED12 A7E2 F290 B07B 7137 73AA 171F 370F 2E64 75D3 2354 3A5C 689E 2D79 DEFA 1B83 E7CB 7A8D 1FF6 2CAA 20D5 934C B3DA 9A04 AE2B B75D 66E8 9C2B EC97 3F33 2457 D903 B7C7 CA4B 79E3 F198 875D 2565 5DF8 31E3 3D4D 45AB 8F14 CF25 80E8 2DD5 5C4B 74AD AF5E A25A 9C54 13B1 D5EF DAE2 BA99 81E6 7F68 C7EC 6A8B EE31 3CD1 86B3 15AB 4ECE 43ED 6C0C 5E86 4826 CB45 4CE5 05A7 AFAB 7887 DB3C 78CA 6845 76FA 65C9 BAE5 A79F C137 15ED 3884 A739 C523 B17E 8466 F60D 3E8E 855C 390A B90B 5BE5 354C 9B81 }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_ecdsa_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;996069645FAD895FCAE3634D78CA7DC5F4FD6521&quot;), creation_time: 1792746252, pk_algo: ECDSA, mpis: ECDSA { curve: NistP256, q: 515 bits: 047B 125A 5731 2A1F E4B3 1253 A19C DAD1 CAD6 5AFA E727 956F C43D E288 5B05 F414 76F6 C120 B92B 2362 7617 49E5 40F4 2F4B CABA 2B91 6AEB 17EA 12B2 F163 04B6 6410 EE }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_mldsa44_ed25519_key.pub
Err(SshKey(Encoding(Label(LabelError { label: &quot;ssh-mldsa44-ed25519&quot; }))))

thread &#x27;test_create_subkey_from_ssh_host_key&#x27; (4750) panicked at sshd-openpgp-auth/tests/import_ssh_hostkeys.rs:46:9:
assertion failed: subkey.is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_create_subkey_from_ssh_host_key

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.22s

error: test failed, to rerun pass `--test import_ssh_hostkeys`</pre>

nam-shub-of-enki
<pre>for more information.
Could not read `org-id-locations&#x27; from /build/source/.emacs.d/.org-id-locations, setting it to nil
Tangled 14 code blocks from .entangle.3XLM6A.org
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
install -d .emacs.d
emacs -Q --batch --init-directory $(pwd)/.emacs.d --load tools/entangle.el -f +organized-entanglement --kill
Warning (files): Missing `lexical-binding&#x27; cookie in &quot;/build/source/tools/entangle.el&quot;.
You can add one with `M-x elisp-enable-lexical-binding RET&#x27;.
See `(elisp)Selecting Lisp Dialect&#x27; and `(elisp)Converting to Lexical Binding&#x27;
for more information.
Could not read `org-id-locations&#x27; from /build/source/.emacs.d/.org-id-locations, setting it to nil
Tangled 14 code blocks from .entangle.3XvJc2.org
&quot;iocaine&quot; -c examples/iocaine-config.kdl test
==&gt; main &lt;==

thread &#x27;main&#x27; (57) panicked at /build/iocaine-3.5.1-vendor/source-registry-0/cranelift-jit-0.120.2/src/compiled_blob.rs:56:80:
called `Result::unwrap()` on an `Err` value: TryFromIntError(PosOverflow)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: recipe `tests` was terminated on line 32 by signal 6</pre>

---

sshd-openpgp-auth
<pre>public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_ecdsa_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;0E86D346460397D74B2685C57CCED5271319584C&quot;), creation_time: 1792746286, pk_algo: ECDSA, mpis: ECDSA { curve: NistP256, q: 515 bits: 0417 19D4 845A 54C7 C089 7986 53F1 3BBE 8696 E9E6 B5B8 254B 32B4 8352 6CEC 028C C0FC 3903 EDD5 06D5 FCFF 5C51 4581 3FDA 3706 9B76 3CC5 D56E 2ED3 941E 8F52 08B0 14 }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_ed25519_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;B8F2B4CACBF1F09EC701016B032812FAFA06422B&quot;), creation_time: 1792746286, pk_algo: EdDSA, mpis: EdDSA { curve: Ed25519, q: 263 bits: 404B F172 581C B718 8FA0 0733 54F7 CDD8 130A 5764 0591 DF5B E518 68C9 1977 E100 76 }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_rsa_key.pub
Ok(V4(Key4 { fingerprint: Fingerprint(&quot;F5EEE13E33287666A16DE4BE3E75B96D70CB9A5C&quot;), creation_time: 1792746286, pk_algo: RSAEncryptSign, mpis: RSA { e: 17 bits: 0100 01, n: 3072 bits: 99D8 4CBF 2EAB C92D 746C 9BC5 D694 09AD EE5F 4194 F3B8 1A4C 35D4 B8C2 24F0 07C1 6CD6 5240 4560 5E41 5D83 033D AEB3 4B45 DF97 3A88 B5C2 407C 816F A067 45B8 9F2F D490 FCCD 09E7 55E7 76ED 21FB E228 554C 2E8A 1922 B2E6 17A7 CACF F57F FF71 5422 3DC6 7C63 B4B7 9087 F8A1 0985 2545 9D47 6A99 6F34 D319 87A3 1AB3 E2AE 9380 8D7C 5FB1 5A89 7D68 9A96 982C DA87 5350 E05F 86E1 2F70 9811 840E FD29 5BCC 8876 6468 B027 0BFD A458 E722 AEE2 1121 90B8 21D1 D1A7 32C1 49BF F94B 1C10 2896 2DB1 8663 09DE 0FD3 E9CC 0569 2479 D2EA 6050 3186 054B 9AB4 0461 289D 2EF5 BF7E 1C0B 3889 C08D 66E3 26E7 F270 783A 3EA3 C657 AC0E 519B 8DFD 34BB D0AD 629E 8849 5EBC E8B6 5C05 8565 D200 0116 81F1 BD95 6C85 D07B 6EEF 3D69 2EAF 9F69 9084 EE5C AB74 DACD 5D6C D0C5 5060 67BF B4D9 7CB4 987D C229 6AB4 0A58 11FA CA60 0279 270E 2095 CA41 5614 CEA6 6F32 F74F 101A BA80 A2E3 B6D2 45B0 3B90 2883 0226 53A3 E4D4 198E A13F 41F3 DF5F 4842 A553 3810 F530 AA8C 6368 4C4E 58FA A5B4 4A81 877C 0B4C E86E 3FDD }, secret: None }))
public key: /build/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_mldsa44_ed25519_key.pub
Err(SshKey(Encoding(Label(LabelError { label: &quot;ssh-mldsa44-ed25519&quot; }))))

thread &#x27;test_create_subkey_from_ssh_host_key&#x27; (4716) panicked at sshd-openpgp-auth/tests/import_ssh_hostkeys.rs:46:9:
assertion failed: subkey.is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_create_subkey_from_ssh_host_key

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.21s

error: test failed, to rerun pass `--test import_ssh_hostkeys`</pre>

---

sshd-openpgp-auth
<pre>test test_create_subkey_from_ssh_host_key ... FAILED
test test_attach_subkeys_to_cert ... ok

failures:

---- test_create_subkey_from_ssh_host_key stdout ----
public key: /nix/var/nix/builds/nix-11455-1847523700/source/target/testdir-2/import_ssh_hostkeys/common/test_create_subkey_from_ssh_host_key/etc/ssh/ssh_host_mldsa44_ed25519_key.pub
Err(SshKey(Encoding(Label(LabelError { label: &quot;ssh-mldsa44-ed25519&quot; }))))

thread &#x27;test_create_subkey_from_ssh_host_key&#x27; (21904375) panicked at sshd-openpgp-auth/tests/import_ssh_hostkeys.rs:46:9:
assertion failed: subkey.is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_create_subkey_from_ssh_host_key

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.27s

error: test failed, to rerun pass `--test import_ssh_hostkeys`</pre>
