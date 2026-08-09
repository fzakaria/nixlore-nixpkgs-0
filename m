From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 1.57.0 -> 1.58.0
Date: Sun, 09 Aug 2026 21:03:43 +0000
Message-ID: <548926.c5233833238@nixpkgs.nixlore.dev>
In-Reply-To: <548926@nixpkgs.nixlore.dev>
References: <548926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548926#issuecomment-5233833238
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548926`
Commit: `0f6a94f05bea961cb9e7628897e7435fcce980f6`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- celeste
- open-scq30
- sshd-openpgp-auth

  :white_check_mark: 52 packages built:

- aba
- catppuccin-cursors
- catppuccin-sddm
- cosmic-app-library
- cosmic-applets
- cosmic-bg
- cosmic-comp
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-store
- cosmic-term
- cosmic-workspaces-epoch
- examine
- find-billy
- forecast
- just
- kabeljau
- libcosmicAppHook
- miro
- oboete
- onagre
- pop-launcher
- quick-webapps
- rofi-games
- ssh-openpgp-auth
- tasks
- turnon
- xdg-desktop-portal-cosmic

---

Error logs: `x86_64-linux`

celeste
<pre>
error: cannot find attribute `rustc_layout_scalar_valid_range_start` in this scope
  --&gt; /build/celeste-0.8.3-vendor/source-registry-0/rustix-0.37.27/src/backend/linux_raw/io/errno.rs:28:25
   |
28 | #[cfg_attr(rustc_attrs, rustc_layout_scalar_valid_range_start(0xf001))]
   |                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: cannot find attribute `rustc_layout_scalar_valid_range_end` in this scope
  --&gt; /build/celeste-0.8.3-vendor/source-registry-0/rustix-0.37.27/src/backend/linux_raw/io/errno.rs:29:25
   |
29 | #[cfg_attr(rustc_attrs, rustc_layout_scalar_valid_range_end(0xffff))]
   |                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

   Compiling num-bigint v0.4.5
   Compiling glib-macros v0.16.8
   Compiling async-lock v2.8.0
   Compiling webpki v0.22.4
error: could not compile `rustix` (lib) due to 4 previous errors
warning: build failed, waiting for other jobs to finish...
error: recipe `build` failed on line 4 with exit code 101</pre>

open-scq30
<pre>./cli/scripts/uninstall.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash&quot;
./scripts/soundcore-device-name.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash&quot;
./scripts/get-next-version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash&quot;
./scripts/set-version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash&quot;
./scripts/bump-version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash&quot;
./scripts/update-build-tool-versions.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/7ik8057hajl6vq9j40h3jracxjn0bb5x-bash-5.3p15/bin/bash&quot;
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/open-scq30-2.6.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
error: the `which()` function requires `set lists`
  ——▶ justfile:14:14
   │
14 │ fdfind := if which(&quot;fdfind&quot;) == &quot;&quot; { &quot;fd&quot; } else { &quot;fdfind&quot; }
   │              ^^^^^</pre>

sshd-openpgp-auth
<pre>running 2 tests
test test_scan_remote_keys ... ignored, requires access to the internet
test test_parse_known_hosts ... FAILED

failures:

---- test_parse_known_hosts stdout ----
[PublicKey { key_data: Rsa(RsaPublicKey { e: Mpint(010001), n: Mpint(00C69B5C385DB12E8D578724020B22835C688C992A1542EBAA81549433660677E1B6B2BDFCBD432E5BBFA51706871B1848584DF1D6CE25E0EFDFE9C60E4C7B00C6255EAF716EF151A194B8F0E8CC92DE9E445F81E7C3C1D979CF9BF2DA8491C947A7B1A41D7CBD249F13230D2AFFC4C7B6E5654CE55C326C9D87BD43438DA591AEB27BE6A7BD03D7EA5D560E5A0894AC93F167B6FE53A9DD7AFF17B3C81730CFE01450C55351118BE8A402C3C4436C6B9A4D55EC427B7C0A824295AD590507B17D8FD197919112F2A8C23839656DBA57F3BB79B58F9BE5124A42E0BDFEAD77B497502589C77962F615BC99BB4FC03E3504B16B919AB4800A401ED75A6984D2E0DDAD6DB6594F81B12B02864D8CB1C1E11FC240B1F45CEA1A4572D9220B5951390BC1EA4D632A8C75D593F416961903162C18F4E39080CD3F43F0BD58F5F7605CA79F3FDBAD86D884884054C05AF9DA9D2ABC22A8F97FF8636DF347B03597037CCA385AA77B959EB59B2A48AE2DBD843F6E69A8AAEE17E06D11A9A53D56024CBEE1) }), comment: &quot;nixbld@localhost&quot; }, PublicKey { key_data: Other(OpaquePublicKey { algorithm: Other(AlgorithmName { id: &quot;ssh-mldsa44-ed25519@openssh.com&quot; }), key: OpaquePublicKeyBytes([221, 30, 224, 155, 179, 227, 178, 19, 95, 87, 207, 225, 28, 14, 5, 143, 151, 162, 61, 144, 74, 236, 19, 53, 252, 229, 189, 214, 207, 35, 117, 145, 108, 227, 235, 71, 189, 158, 167, 187, 230, 13, 184, 80, 57, 187, 22, 38, 199, 100, 63, 241, 237, 125, 0, 146, 28, 164, 162, 253, 159, 159, 128, 63, 6, 17, 236, 199, 231, 131, 43, 206, 160, 73, 212, 19, 109, 12, 53, 127, 235, 182, 141, 238, 100, 133, 205, 217, 130, 4, 41, 27, 25, 221, 73, 69, 43, 132, 128, 66, 234, 150, 48, 2, 117, 83, 119, 197, 95, 196, 65, 237, 182, 14, 96, 103, 211, 167, 28, 144, 95, 51, 97, 115, 245, 104, 246, 23, 227, 140, 78, 47, 225, 40, 236, 46, 107, 182, 26, 220, 141, 106, 180, 234, 146, 226, 71, 236, 195, 229, 242, 76, 51, 10, 232, 163, 122, 92, 229, 177, 210, 155, 224, 183, 36, 167, 176, 125, 187, 98, 247, 139, 208, 63, 88, 96, 50, 161, 137, 65, 85, 64, 95, 183, 183, 45, 64, 227, 53, 60, 34, 152, 213, 238, 13, 218, 222, 41, 156, 101, 121, 52, 116, 255, 64, 180, 143, 205, 148, 12, 254, 244, 106, 217, 197, 160, 175, 236, 45, 55, 243, 163, 171, 30, 134, 230, 136, 203, 181, 111, 101, 120, 113, 12, 99, 84, 183, 215, 58, 155, 149, 149, 158, 72, 14, 75, 35, 169, 118, 142, 51, 118, 121, 38, 13, 167, 4, 219, 156, 64, 125, 212, 130, 234, 115, 250, 185, 133, 227, 202, 110, 20, 25, 239, 39, 56, 73, 110, 203, 44, 223, 5, 188, 149, 213, 12, 82, 112, 103, 240, 6, 215, 132, 206, 168, 65, 16, 108, 172, 63, 159, 69, 180, 80, 181, 40, 62, 68, 84, 58, 159, 206, 132, 138, 203, 224, 181, 251, 251, 179, 97, 145, 32, 222, 169, 54, 221, 52, 110, 210, 221, 252, 25, 150, 173, 141, 238, 163, 181, 93, 84, 20, 174, 114, 215, 121, 208, 200, 38, 95, 214, 184, 78, 104, 50, 172, 118, 70, 181, 103, 182, 60, 191, 122, 172, 114, 236, 156, 173, 168, 209, 34, 231, 107, 175, 249, 117, 143, 252, 162, 158, 250, 165, 121, 136, 209, 234, 7, 121, 204, 50, 139, 186, 218, 117, 11, 254, 34, 22, 7, 163, 167, 24, 119, 186, 215, 104, 218, 58, 153, 191, 158, 236, 121, 34, 38, 96, 35, 169, 151, 136, 101, 101, 228, 114, 246, 198, 6, 34, 66, 41, 188, 49, 243, 115, 33, 207, 16, 234, 120, 120, 164, 74, 15, 133, 160, 142, 189, 92, 140, 254, 250, 193, 139, 128, 95, 110, 233, 43, 152, 78, 129, 13, 129, 63, 63, 61, 21, 136, 236, 147, 137, 90, 172, 226, 93, 245, 168, 112, 217, 36, 207, 168, 85, 59, 33, 126, 20, 87, 245, 97, 69, 175, 4, 219, 248, 153, 55, 67, 28, 57, 189, 29, 177, 55, 177, 199, 47, 106, 150, 218, 85, 198, 223, 237, 115, 140, 234, 81, 117, 194, 78, 210, 97, 251, 206, 36, 23, 21, 2, 174, 158, 159, 94, 191, 5, 17, 49, 64, 191, 63, 245, 18, 177, 0, 251, 91, 129, 107, 128, 117, 214, 142, 46, 143, 213, 125, 182, 246, 138, 11, 37, 53, 215, 197, 39, 136, 109, 52, 79, 163, 190, 226, 203, 171, 73, 30, 6, 48, 135, 185, 171, 52, 177, 211, 51, 45, 125, 98, 160, 253, 194, 248, 59, 239, 215, 201, 84, 206, 82, 54, 197, 234, 82, 71, 121, 18, 85, 139, 181, 118, 103, 164, 19, 135, 250, 152, 56, 169, 36, 113, 70, 181, 172, 104, 167, 165, 160, 165, 75, 203, 206, 136, 108, 134, 84, 126, 95, 248, 103, 252, 118, 127, 216, 199, 151, 4, 224, 58, 98, 94, 224, 79, 198, 140, 38, 110, 63, 228, 36, 190, 29, 63, 2, 117, 58, 136, 122, 14, 133, 63, 212, 51, 94, 74, 35, 157, 77, 108, 138, 118, 164, 230, 52, 213, 108, 140, 244, 77, 0, 104, 200, 208, 25, 26, 216, 199, 213, 120, 179, 97, 161, 176, 81, 76, 131, 97, 111, 152, 78, 71, 233, 43, 202, 100, 126, 64, 32, 185, 248, 16, 212, 115, 247, 25, 202, 228, 37, 172, 57, 153, 50, 149, 65, 145, 195, 107, 118, 225, 104, 73, 67, 114, 201, 234, 32, 71, 47, 218, 249, 101, 44, 102, 147, 55, 233, 97, 59, 92, 155, 27, 231, 132, 106, 201, 240, 165, 74, 100, 90, 246, 139, 174, 156, 191, 122, 239, 214, 246, 171, 84, 70, 34, 166, 191, 173, 217, 223, 143, 106, 180, 15, 198, 123, 91, 196, 81, 119, 202, 32, 235, 81, 12, 15, 59, 97, 80, 26, 214, 165, 86, 19, 46, 72, 219, 65, 245, 222, 187, 158, 78, 14, 73, 201, 190, 71, 183, 145, 60, 198, 228, 112, 168, 146, 144, 118, 34, 8, 249, 143, 251, 55, 185, 0, 171, 23, 196, 51, 82, 97, 135, 100, 217, 140, 41, 88, 206, 97, 222, 229, 133, 2, 183, 158, 11, 155, 152, 75, 211, 202, 39, 203, 82, 200, 67, 31, 118, 101, 2, 163, 89, 175, 175, 223, 198, 60, 16, 227, 168, 48, 253, 5, 96, 175, 206, 134, 1, 122, 138, 148, 214, 140, 129, 122, 117, 18, 57, 243, 95, 116, 143, 71, 140, 197, 94, 218, 91, 242, 22, 143, 188, 22, 79, 62, 79, 87, 216, 201, 121, 51, 202, 132, 65, 128, 255, 162, 38, 134, 179, 9, 89, 70, 121, 19, 206, 127, 208, 178, 60, 16, 22, 229, 237, 178, 250, 208, 83, 59, 73, 211, 89, 135, 202, 136, 65, 174, 118, 183, 92, 207, 144, 239, 244, 157, 138, 73, 5, 122, 157, 171, 129, 229, 22, 25, 147, 37, 102, 198, 148, 77, 50, 241, 111, 51, 55, 102, 138, 57, 80, 176, 82, 62, 75, 153, 11, 63, 71, 239, 9, 27, 81, 159, 111, 142, 11, 222, 150, 69, 59, 205, 244, 200, 158, 11, 101, 82, 252, 251, 96, 250, 255, 75, 67, 18, 81, 23, 122, 57, 105, 207, 203, 30, 234, 219, 229, 233, 8, 21, 24, 10, 122, 135, 44, 54, 61, 236, 225, 55, 155, 129, 35, 226, 241, 167, 240, 128, 199, 19, 81, 98, 198, 17, 86, 19, 212, 182, 20, 239, 96, 134, 64, 244, 231, 209, 223, 50, 156, 32, 203, 61, 159, 151, 129, 116, 247, 79, 208, 133, 4, 5, 197, 240, 34, 142, 129, 210, 222, 246, 142, 9, 128, 49, 28, 153, 115, 94, 168, 223, 182, 200, 43, 193, 125, 179, 6, 30, 185, 218, 2, 226, 177, 4, 71, 86, 220, 48, 9, 100, 64, 211, 51, 246, 240, 188, 78, 2, 107, 57, 152, 15, 177, 110, 130, 152, 6, 102, 106, 230, 201, 230, 241, 56, 78, 212, 234, 73, 205, 19, 20, 193, 109, 34, 46, 114, 45, 9, 123, 97, 12, 39, 163, 101, 32, 30, 45, 135, 69, 167, 197, 145, 211, 181, 80, 6, 100, 241, 165, 254, 155, 241, 174, 181, 161, 19, 83, 181, 233, 48, 161, 35, 223, 205, 237, 141, 53, 231, 119, 249, 75, 186, 207, 195, 172, 147, 68, 219, 215, 168, 183, 31, 157, 102, 104, 67, 217, 238, 231, 211, 80, 209, 93, 48, 122, 234, 29, 98, 112, 148, 12, 114, 226, 130, 40, 83, 17, 185, 147, 133, 104, 7, 107, 56, 9, 237, 173, 177, 119, 17, 5, 100, 219, 217, 4, 73, 31, 125, 73, 130, 26, 195, 205, 26, 247, 140, 69, 40, 230, 102, 27, 192, 56, 68, 76, 85, 95, 135, 125, 195, 91, 32, 231, 11, 8, 87, 85, 43, 59, 214, 224, 69, 145, 71, 169, 26, 103, 101, 82, 77, 190, 60, 24, 186, 152, 244, 84, 131, 204, 236, 96, 19, 47, 170, 236, 175, 132, 26, 38, 118, 80, 180, 106, 153, 197, 47]) }), comment: &quot;nixbld@localhost&quot; }, PublicKey { key_data: Ecdsa(NistP256(EncodedPoint(Uncompressed { x: [95, 150, 184, 196, 58, 129, 135, 207, 169, 101, 227, 54, 163, 55, 30, 224, 189, 247, 102, 36, 227, 15, 202, 149, 142, 65, 233, 173, 140, 195, 158, 217], y: [132, 29, 47, 69, 19, 95, 129, 174, 74, 89, 82, 174, 196, 53, 154, 9, 159, 105, 160, 50, 120, 109, 59, 31, 108, 210, 207, 250, 113, 35, 7, 57] }))), comment: &quot;nixbld@localhost&quot; }, PublicKey { key_data: Ed25519(Ed25519PublicKey([66, 135, 239, 101, 102, 255, 110, 239, 199, 229, 218, 202, 201, 136, 210, 54, 157, 103, 137, 76, 56, 160, 46, 50, 37, 125, 12, 109, 87, 214, 163, 197])), comment: &quot;nixbld@localhost&quot; }]

thread &#x27;test_parse_known_hosts&#x27; (5084) panicked at sshd-openpgp-auth/tests/import_remote.rs:19:5:
assertion failed: ssh_public_keys.len() == 3
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_parse_known_hosts

test result: FAILED. 0 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.30s

error: test failed, to rerun pass `--test import_remote`</pre>
