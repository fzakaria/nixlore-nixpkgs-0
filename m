From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.163.0 -> 0.164.0
Date: Fri, 23 Oct 2026 13:20:14 +0000
Message-ID: <577857.patch.63a94b9a878f@nixpkgs.nixlore.dev>
In-Reply-To: <577857@nixpkgs.nixlore.dev>
References: <577857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577857/commits/63a94b9a878f718c5d00e8887cf17816bc04b5d5
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/librusty_v8.nix             | 10 +++++-----
 pkgs/by-name/co/codex/librusty_v8_src_binding.nix | 10 +++++-----
 pkgs/by-name/co/codex/no-daemon_auto_start.patch  |  4 ++--
 pkgs/by-name/co/codex/package.nix                 |  8 ++++----
 4 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/co/codex/librusty_v8.nix b/pkgs/by-name/co/codex/librusty_v8.nix
index 88b95d60b50d..d3b9a047d413 100644
--- a/pkgs/by-name/co/codex/librusty_v8.nix
+++ b/pkgs/by-name/co/codex/librusty_v8.nix
@@ -2,11 +2,11 @@
 { fetchLibrustyV8 }:
 
 fetchLibrustyV8 {
-  version = "150.4.0";
+  version = "152.2.0";
   shas = {
-    x86_64-linux = "0v5hi3s56b6yk7nh5n0wygh7fn0j41yyjz5903r227qv0yvzssaq";
-    aarch64-linux = "1lvx9xjzv7ibqvg5jnaxqaaim0lw4dwfgf6kw0pjfdrkmm97s5xp";
-    riscv64-linux = "1lmx74mwavvx6rbwa7aq0pkjc58mxqy9hysbhpkhc3573360jdjh";
-    aarch64-darwin = "043bgs3hcvrn1yzknrxchqnki8r9p7ggk9zbiaqwa8mqhlagin6c";
+    x86_64-linux = "0g7d1wpw2yair4i2acvb46mjj86m6ifz9b63na6bszxpzjd3ws5n";
+    aarch64-linux = "0g8zjc7w4f853nrmkb3g9qsv7nvg37qdmdv57xc2wlw2y6xrc0f4";
+    riscv64-linux = "06dp1xiy033lcaaglmglihxca2l250i9f1d4ln5hh3k30ki9ryw7";
+    aarch64-darwin = "09s2vga3bf8r1x918v80yamvx7fx6q919vbvvh85yjxd8i24i9d4";
   };
 }
diff --git a/pkgs/by-name/co/codex/librusty_v8_src_binding.nix b/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
index 26e2b94a1212..dea62f7fdad3 100644
--- a/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
+++ b/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
@@ -2,11 +2,11 @@
 { fetchLibrustyV8SrcBinding }:
 
 fetchLibrustyV8SrcBinding {
-  version = "150.4.0";
+  version = "152.2.0";
   shas = {
-    x86_64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
-    aarch64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
-    riscv64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
-    aarch64-darwin = "0krrb2vh4skvfmzwpcqkl55bg2gyn943drqa8snp16lwz06dynna";
+    x86_64-linux = "1m8rqlp3xpgcvd65xsy56aq7z9qr4nl7r7g62xh8myg0vgn5yk9y";
+    aarch64-linux = "1m8rqlp3xpgcvd65xsy56aq7z9qr4nl7r7g62xh8myg0vgn5yk9y";
+    riscv64-linux = "1m8rqlp3xpgcvd65xsy56aq7z9qr4nl7r7g62xh8myg0vgn5yk9y";
+    aarch64-darwin = "1dg3sxnn2ci01m1hywmanlbp2mmja5jlmvn2yhmyn5d5php6bmdr";
   };
 }
diff --git a/pkgs/by-name/co/codex/no-daemon_auto_start.patch b/pkgs/by-name/co/codex/no-daemon_auto_start.patch
index 56fab3abe647..e20b8056a9ff 100644
--- a/pkgs/by-name/co/codex/no-daemon_auto_start.patch
+++ b/pkgs/by-name/co/codex/no-daemon_auto_start.patch
@@ -1,6 +1,6 @@
 --- a/features/src/lib.rs
 +++ b/features/src/lib.rs
-@@ -941,7 +941,7 @@
+@@ -1055,7 +1055,7 @@
          id: Feature::DaemonAutoStart,
          key: "daemon_auto_start",
          stage: Stage::Stable,
@@ -8,4 +8,4 @@
 +        default_enabled: false,
      },
      FeatureSpec {
-         id: Feature::TranscriptV2,
+         id: Feature::AppServerWebSocketCompression,
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index b38499e623a3..8bccf0d1770f 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -68,21 +68,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.163.0";
+  version = "0.164.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-Fa9dfiGJy+uqSF4A0EM6AQQhhjQdu+jfhKzqXid9PNA=";
+    hash = "sha256-iib2+qQcGewC4Ga8cA80sInDJpzdSxDJP0y1DDOouI4=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "83086188ae0614bd882818ff1aa23f3194962012";
+  buildCommit = "6aaac694803004a63c6f393d153c96d22521a6b9";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-TG1fDHQCRDDbk+G0NS/9NTouJupq0Zisi4LIJY4SgYw=";
+  cargoHash = "sha256-0N2mEGqEl2ZjWqlbraVCWP0eoITgwmT9uO/1w/1eJno=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
