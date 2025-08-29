From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 3.4.0 -> 3.5.0
Date: Fri, 29 Aug 2025 14:30:25 +0000
Message-ID: <438273.c3237236345@nixpkgs.nixlore.dev>
In-Reply-To: <438273@nixpkgs.nixlore.dev>
References: <438273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438273#issuecomment-3237236345
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438273`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17325909272

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.nixpkgs-review
- lixPackageSets.lix_2_90.nixpkgs-review.dist

  :x: 2 packages failed to build:

- kcl
- sus-compiler

  :white_check_mark: 21 packages built:

- chirpstack-concentratord
- crush
- gcalcli
- gcalcli.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.lix_2_91.nixpkgs-review
- lixPackageSets.lix_2_91.nixpkgs-review.dist
- lixPackageSets.lix_2_92.nixpkgs-review
- lixPackageSets.lix_2_92.nixpkgs-review.dist
- mdwatch
- mlv-app
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- xosd-xft

---

Error logs: `x86_64-linux`

sus-compiler
<pre>   |
24 | pub fn wire_name_self_latency(wire: &RealWire, use_latency: bool) -> Cow<'_, str> {
   |                                                                          +++

warning: hiding a lifetime that's elided elsewhere is confusing
   --> src/codegen/system_verilog.rs:574:34
    |
574 |     fn inline_constant_to_string(&self) -> Cow<str> {
    |                                  ^^^^^     -------- the same lifetime is hidden here
    |                                  |
    |                                  the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `'_` for type paths
    |
574 |     fn inline_constant_to_string(&self) -> Cow<'_, str> {
    |                                                +++

warning: `sus_compiler` (bin "sus_compiler") generated 4 warnings
error: could not compile `sus_compiler` (bin "sus_compiler") due to 1 previous error; 4 warnings emitted</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.nixpkgs-review
- lixPackageSets.lix_2_90.nixpkgs-review.dist

  :x: 2 packages failed to build:

- kcl
- sus-compiler

  :white_check_mark: 20 packages built:

- chirpstack-concentratord
- crush
- gcalcli
- gcalcli.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.lix_2_91.nixpkgs-review
- lixPackageSets.lix_2_91.nixpkgs-review.dist
- lixPackageSets.lix_2_92.nixpkgs-review
- lixPackageSets.lix_2_92.nixpkgs-review.dist
- mdwatch
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- xosd-xft

---

Error logs: `aarch64-linux`

sus-compiler
<pre>   |
24 | pub fn wire_name_self_latency(wire: &RealWire, use_latency: bool) -> Cow<'_, str> {
   |                                                                          +++

warning: hiding a lifetime that's elided elsewhere is confusing
   --> src/codegen/system_verilog.rs:574:34
    |
574 |     fn inline_constant_to_string(&self) -> Cow<str> {
    |                                  ^^^^^     -------- the same lifetime is hidden here
    |                                  |
    |                                  the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `'_` for type paths
    |
574 |     fn inline_constant_to_string(&self) -> Cow<'_, str> {
    |                                                +++

warning: `sus_compiler` (bin "sus_compiler") generated 4 warnings
error: could not compile `sus_compiler` (bin "sus_compiler") due to 1 previous error; 4 warnings emitted</pre>

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.nixpkgs-review
- lixPackageSets.lix_2_90.nixpkgs-review.dist

  :x: 2 packages failed to build:

- kcl
- sus-compiler

  :white_check_mark: 18 packages built:

- crush
- gcalcli
- gcalcli.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.lix_2_91.nixpkgs-review
- lixPackageSets.lix_2_91.nixpkgs-review.dist
- lixPackageSets.lix_2_92.nixpkgs-review
- lixPackageSets.lix_2_92.nixpkgs-review.dist
- mdwatch
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist

---

Error logs: `x86_64-darwin`

sus-compiler
<pre>   |
24 | pub fn wire_name_self_latency(wire: &RealWire, use_latency: bool) -> Cow<'_, str> {
   |                                                                          +++

warning: hiding a lifetime that's elided elsewhere is confusing
   --> src/codegen/system_verilog.rs:574:34
    |
574 |     fn inline_constant_to_string(&self) -> Cow<str> {
    |                                  ^^^^^     -------- the same lifetime is hidden here
    |                                  |
    |                                  the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `'_` for type paths
    |
574 |     fn inline_constant_to_string(&self) -> Cow<'_, str> {
    |                                                +++

warning: `sus_compiler` (bin "sus_compiler") generated 4 warnings
error: could not compile `sus_compiler` (bin "sus_compiler") due to 1 previous error; 4 warnings emitted</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.nixpkgs-review
- lixPackageSets.lix_2_90.nixpkgs-review.dist

  :x: 2 packages failed to build:

- kcl
- sus-compiler

  :white_check_mark: 18 packages built:

- crush
- gcalcli
- gcalcli.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.lix_2_91.nixpkgs-review
- lixPackageSets.lix_2_91.nixpkgs-review.dist
- lixPackageSets.lix_2_92.nixpkgs-review
- lixPackageSets.lix_2_92.nixpkgs-review.dist
- mdwatch
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist

---

Error logs: `aarch64-darwin`

sus-compiler
<pre>   |
24 | pub fn wire_name_self_latency(wire: &RealWire, use_latency: bool) -> Cow<'_, str> {
   |                                                                          +++

warning: hiding a lifetime that's elided elsewhere is confusing
   --> src/codegen/system_verilog.rs:574:34
    |
574 |     fn inline_constant_to_string(&self) -> Cow<str> {
    |                                  ^^^^^     -------- the same lifetime is hidden here
    |                                  |
    |                                  the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `'_` for type paths
    |
574 |     fn inline_constant_to_string(&self) -> Cow<'_, str> {
    |                                                +++

warning: `sus_compiler` (bin "sus_compiler") generated 4 warnings
error: could not compile `sus_compiler` (bin "sus_compiler") due to 1 previous error; 4 warnings emitted</pre>
