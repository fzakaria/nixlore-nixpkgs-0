From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age: 1.3.2 -> 1.4.0
Date: Sat, 05 Dec 2026 13:02:23 +0000
Message-ID: <597918.patch.4b6ff09072e8@nixpkgs.nixlore.dev>
In-Reply-To: <597918@nixpkgs.nixlore.dev>
References: <597918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597918/commits/4b6ff09072e802fe8bec2e5b7658ed14fd2830cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FiloSottile/age/releases/tag/v1.4.0
Diff: https://github.com/FiloSottile/age/compare/v1.3.2...v1.4.0
(cherry picked from commit a052c4a63a5fe46d6f65b9fca1142137dfe8088e)
---
 doc/release-notes/rl-2611.section.md | 2 ++
 pkgs/by-name/ag/age/package.nix      | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0562169b633e..efb1ef0f9ad5 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -47,6 +47,8 @@
   The configuration files moved from `share/arsenik/` to `share/kanata-config-aekeynox/` and follow the upstream file layout;
   kanata configurations that include them directly must be updated. See upstream's [`kanata.kbd`](https://github.com/OneDeadKey/kanata-config-aekeynox/blob/main/kanata.kbd).
 
+- `age` has been updated from 1.3.2 to 1.4.0. `age-keygen` now defaults to post-quantum keys and `age` warns on any use of legacy non-PQ keys. See the [upstream release notes](https://github.com/FiloSottile/age/releases/tag/v1.4.0) and <https://age-encryption.org/pq-warning> for more information.
+
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
   - Middleware in `http.middleware` now run left to right; reverse the list to keep the previous order.
   - The Zipkin tracing exporter has been removed; use OTLP.
diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index 679e1b12ac9c..18068aa72d9d 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -18,13 +18,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "age";
-  version = "1.3.2";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "age";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A1VUzovKWxwelSc9/xofBwTfbRil9t75fRavb5p2JlA=";
+    hash = "sha256-nigbTdhVWlG9Hc6zuMg2Fdxub3AxMul9YIlV1yGhKtA=";
   };
 
   vendorHash = "sha256-cNh9U7OjoxewskX/+Ezln+U7p44g2h+Zx1dVKAaK6Ww=";
