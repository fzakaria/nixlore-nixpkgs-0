From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/doc/rl-2511: Distinguish core incompatibilities
Date: Fri, 25 Jul 2025 13:24:14 +0000
Message-ID: <428328.patch.0b762b7dd885@nixpkgs.nixlore.dev>
In-Reply-To: <428328@nixpkgs.nixlore.dev>
References: <428328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428328/commits/0b762b7dd885f940d799f59fac004b67b369e118
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 9e5212541d47..41f002bd7fb4 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -78,10 +78,17 @@
 
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
-<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+Core incompatibilities that may affect any user:
+
 
 - The Perl implementation of the `switch-to-configuration` program is removed. All switchable systems now use the Rust rewrite. Any prior usage of `system.switch.enableNg` must now be removed. If you have any outstanding issues with the new implementation, please open an issue on GitHub.
 
+Incompatibilities in modules:
+
+<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the appropriate category instead. -->
+
+<!-- FIXME: move Nixpkgs changes to Nixpkgs release notes -->
+
 - The `no-broken-symlink` build hook now also fails builds whose output derivation contains links to $TMPDIR (typically /build, which contains the build directory).
 
 - The `services.polipo` module has been removed as `polipo` is unmaintained and archived upstream.
