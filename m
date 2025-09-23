From: "lesbiannix" <lesbiannix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intelli-shell:_0.2.7_=E2=86=92_3.1.0?=
Date: Tue, 23 Sep 2025 11:59:45 +0000
Message-ID: <445490.c3323703847@nixpkgs.nixlore.dev>
In-Reply-To: <445490@nixpkgs.nixlore.dev>
References: <445490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445490#issuecomment-3323703847
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
intelli-shell> error[E0277]: `SearchCommandTuning` doesn't implement `std::fmt::Debug`
intelli-shell>    --> src/config.rs:183:5
intelli-shell>     |
intelli-shell> 180 | #[derive(Debug, PartialEq)]
intelli-shell>     |          ----- in this derive macro expansion
intelli-shell> ...
intelli-shell> 183 |     pub commands: SearchCommandTuning,
intelli-shell>     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ the trait `std::fmt::Debug` is not implemented for `SearchCommandTuning`
intelli-shell>     |
intelli-shell>     = note: add `#[derive(Debug)]` to `SearchCommandTuning` or manually `impl std::fmt::Debug for SearchCommandTuning`
intelli-shell> help: consider annotating `SearchCommandTuning` with `#[derive(Debug)]`
intelli-shell>     |
intelli-shell> 192 + #[derive(Debug)]
intelli-shell> 193 | pub struct SearchCommandTuning {
intelli-shell>     |
intelli-shell>
intelli-shell> error[E0277]: `SearchVariableTuning` doesn't implement `std::fmt::Debug`
intelli-shell>    --> src/config.rs:185:5
intelli-shell>     |
intelli-shell> 180 | #[derive(Debug, PartialEq)]
intelli-shell>     |          ----- in this derive macro expansion
intelli-shell> ...
intelli-shell> 185 |     pub variables: SearchVariableTuning,
intelli-shell>     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ the trait `std::fmt::Debug` is not implemented for `SearchVariableTuning`
intelli-shell>     |
intelli-shell>     = note: add `#[derive(Debug)]` to `SearchVariableTuning` or manually `impl std::fmt::Debug for SearchVariableTuning`
intelli-shell> help: consider annotating `SearchVariableTuning` with `#[derive(Debug)]`
intelli-shell>     |
intelli-shell> 264 + #[derive(Debug)]
intelli-shell> 265 | pub struct SearchVariableTuning {
intelli-shell>     |
intelli-shell>
intelli-shell> error[E0369]: binary operation `==` cannot be applied to type `SearchCommandTuning`
intelli-shell>    --> src/config.rs:183:5
intelli-shell>     |
intelli-shell> 180 | #[derive(Debug, PartialEq)]
intelli-shell>     |                 --------- in this derive macro expansion
intelli-shell> ...
intelli-shell> 183 |     pub commands: SearchCommandTuning,
intelli-shell>     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
intelli-shell>     |
intelli-shell> note: an implementation of `PartialEq` might be missing for `SearchCommandTuning`
intelli-shell>    --> src/config.rs:192:1
intelli-shell>     |
intelli-shell> 192 | pub struct SearchCommandTuning {
intelli-shell>     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ must implement `PartialEq`
intelli-shell> help: consider annotating `SearchCommandTuning` with `#[derive(PartialEq)]`
intelli-shell>     |
intelli-shell> 192 + #[derive(PartialEq)]
intelli-shell> 193 | pub struct SearchCommandTuning {
intelli-shell>     |
intelli-shell>
intelli-shell> error[E0369]: binary operation `==` cannot be applied to type `SearchVariableTuning`
intelli-shell>    --> src/config.rs:185:5
intelli-shell>     |
intelli-shell> 180 | #[derive(Debug, PartialEq)]
intelli-shell>     |                 --------- in this derive macro expansion
intelli-shell> ...
intelli-shell> 185 |     pub variables: SearchVariableTuning,
intelli-shell>     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
intelli-shell>     |
intelli-shell> note: an implementation of `PartialEq` might be missing for `SearchVariableTuning`
intelli-shell>    --> src/config.rs:264:1
intelli-shell>     |
intelli-shell> 264 | pub struct SearchVariableTuning {
intelli-shell>     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ must implement `PartialEq`
intelli-shell> help: consider annotating `SearchVariableTuning` with `#[derive(PartialEq)]`
intelli-shell>     |
intelli-shell> 264 + #[derive(PartialEq)]
intelli-shell> 265 | pub struct SearchVariableTuning {
intelli-shell>     |
intelli-shell>
intelli-shell> error[E0277]: `SearchCommandsTextAutoTuning` doesn't implement `std::fmt::Debug`
intelli-shell>    --> src/config.rs:214:5
intelli-shell>     |
intelli-shell> 205 | #[derive(Debug, PartialEq)]
intelli-shell>     |          ----- in this derive macro expansion
intelli-shell> ...
intelli-shell> 214 |     pub auto: SearchCommandsTextAutoTuning,
intelli-shell>     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ the trait `std::fmt::Debug` is not implemented for `SearchCommandsTextAutoTuning`
intelli-shell>     |
intelli-shell>     = note: add `#[derive(Debug)]` to `SearchCommandsTextAutoTuning` or manually `impl std::fmt::Debug for SearchCommandsTextAutoTuning`
intelli-shell> help: consider annotating `SearchCommandsTextAutoTuning` with `#[derive(Debug)]`
intelli-shell>     |
intelli-shell> 221 + #[derive(Debug)]
intelli-shell> 222 | pub struct SearchCommandsTextAutoTuning {
intelli-shell>     |
intelli-shell>
intelli-shell> error[E0369]: binary operation `==` cannot be applied to type `SearchCommandsTextAutoTuning`
intelli-shell>    --> src/config.rs:214:5
intelli-shell>     |
intelli-shell> 205 | #[derive(Debug, PartialEq)]
intelli-shell>     |                 --------- in this derive macro expansion
intelli-shell> ...
intelli-shell> 214 |     pub auto: SearchCommandsTextAutoTuning,
intelli-shell>     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
intelli-shell>     |
intelli-shell> note: an implementation of `PartialEq` might be missing for `SearchCommandsTextAutoTuning`
intelli-shell>    --> src/config.rs:221:1
intelli-shell>     |
intelli-shell> 221 | pub struct SearchCommandsTextAutoTuning {
intelli-shell>     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ must implement `PartialEq`
intelli-shell> help: consider annotating `SearchCommandsTextAutoTuning` with `#[derive(PartialEq)]`
intelli-shell>     |
intelli-shell> 221 + #[derive(PartialEq)]
intelli-shell> 222 | pub struct SearchCommandsTextAutoTuning {
intelli-shell>     |
intelli-shell>
intelli-shell> Some errors have detailed explanations: E0277, E0369.
intelli-shell> For more information about an error, try `rustc --explain E0277`.
intelli-shell> error: could not compile `intelli-shell` (lib) due to 6 previous errors
error: builder for '/nix/store/nksha2sim44nrc24hlq8xxvbjsb3cdal-intelli-shell-3.1.0.drv' failed with exit code 101;
       last 25 log lines:
       >     |
       >
       > error[E0369]: binary operation `==` cannot be applied to type `SearchCommandsTextAutoTuning`
       >    --> src/config.rs:214:5
       >     |
       > 205 | #[derive(Debug, PartialEq)]
       >     |                 --------- in this derive macro expansion
       > ...
       > 214 |     pub auto: SearchCommandsTextAutoTuning,
       >     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |
       > note: an implementation of `PartialEq` might be missing for `SearchCommandsTextAutoTuning`
       >    --> src/config.rs:221:1
       >     |
       > 221 | pub struct SearchCommandsTextAutoTuning {
       >     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ must implement `PartialEq`
       > help: consider annotating `SearchCommandsTextAutoTuning` with `#[derive(PartialEq)]`
       >     |
       > 221 + #[derive(PartialEq)]
       > 222 | pub struct SearchCommandsTextAutoTuning {
       >     |
       >
       > Some errors have detailed explanations: E0277, E0369.
       > For more information about an error, try `rustc --explain E0277`.
       > error: could not compile `intelli-shell` (lib) due to 6 previous errors
       For full logs, run:
         nix log /nix/store/nksha2sim44nrc24hlq8xxvbjsb3cdal-intelli-shell-3.1.0.drv
┏━ 1 Errors:
 ⋮
┃        >     |                 --------- in this derive macro expansion
┃        > ...
┃        > 214 |     pub auto: SearchCommandsTextAutoTuning,
┃        >     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
┃        >     |
┃        > note: an implementation of `PartialEq` might be missing for `Searc…
┃        >    --> src/config.rs:221:1
┃        >     |
┃        > 221 | pub struct SearchCommandsTextAutoTuning {
┃        >     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ must implement `Part…
┃        > help: consider annotating `SearchCommandsTextAutoTuning` with `#[d…
┃        >     |
┃        > 221 + #[derive(PartialEq)]
┃        > 222 | pub struct SearchCommandsTextAutoTuning {
┃        >     |
┃        >
┃        > Some errors have detailed explanations: E0277, E0369.
┃        > For more information about an error, try `rustc --explain E0277`.
┃        > error: could not compile `intelli-shell` (lib) due to 6 previous e…
┃        For full logs, run:
┃          nix log /nix/store/nksha2sim44nrc24hlq8xxvbjsb3cdal-intelli-shell-…
┣━ Dependency Graph:
┃ ⚠ intelli-shell-3.1.0 failed with exit code 101 after ⏱ 3m41s in buildPhase
┣━━━
┗━ ∑ ⚠ Exited after 1 build failures at 13:54:56 after 3m44s
```
