From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] renovate: 44.262.1 -> 45.16.1
Date: Sun, 06 Dec 2026 11:24:28 +0000
Message-ID: <598285.patch.42537e09a225@nixpkgs.nixlore.dev>
In-Reply-To: <598285@nixpkgs.nixlore.dev>
References: <598285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598285/commits/42537e09a2255517c07c711466feb2c337ff0d69
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/renovatebot/renovate/compare/44.262.1...45.16.1

Changelog: https://github.com/renovatebot/renovate/releases/tag/45.0.0
Changelog: https://github.com/renovatebot/renovate/releases/tag/45.16.1
---
 doc/release-notes/rl-2705.section.md | 2 ++
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0af23987f66d..639c01a97fd9 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -34,6 +34,8 @@
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
 
+- `renovate` has been updated to major version 45, which contains breaking changes. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/45.0.0).
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 05ddb1b0282b..c586679ac6e5 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "44.262.1";
+  version = "45.16.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-L3J3ATlm+kbVkX35aJjdGCzsUtZpYFCPanyu/eWpPH4=";
+    hash = "sha256-Do7K4XbGIzXHbP5ZGZe4cQQHd0xGk8d3SSz2us6I7vA=";
   };
 
   postPatch = ''
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-aXvcNgdIRB+0QudcJRJ6Tu9z7T8OAqupGHYxGBdpDgg=";
+    hash = "sha256-ZUS8rJuSSRXzSbg9PWmYT72VuUCUQ1mcXmZgrB8hX48=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;
