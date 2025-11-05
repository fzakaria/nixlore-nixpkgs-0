From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc: cargoAuditHook documentation for the reference
Date: Wed, 05 Nov 2025 17:19:16 +0000
Message-ID: <458881.patch.8788957d2907@nixpkgs.nixlore.dev>
In-Reply-To: <458881@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881/commits/8788957d290786549137b80c91f54ef6c96caf0f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index b79e6e60493a..9f56330e3f7b 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -515,6 +515,9 @@ you of the correct hash.
   environment variable. Features can be specified with
   `cargoBuildNoDefaultFeatures` and `cargoBuildFeatures`. Additional
   Cargo build flags can be passed through `cargoBuildFlags`.
+* `cargoAuditHook`: Use [cargo-audit](https://github.com/rustsec/rustsec/tree/main/cargo-audit) to audit a package's dependencies.
+  Uses RustSec's advisory database to analyse dependencies of a package
+  to see if there are CVEs and other vulnerabilities.
 * `maturinBuildHook`: use [Maturin](https://github.com/PyO3/maturin)
   to build a Python wheel. Similar to `cargoBuildHook`, the optional
   variable `buildAndTestSubdir` can be used to build a crate in a
