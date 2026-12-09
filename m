From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Add 26.11 release notes entry for changed channel name
Date: Wed, 09 Dec 2026 09:10:54 +0000
Message-ID: <599756.patch.fc1d093c7cc0@nixpkgs.nixlore.dev>
In-Reply-To: <599756@nixpkgs.nixlore.dev>
References: <599756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599756/commits/fc1d093c7cc0bd55fd4b22348c619d791d8b3e81
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

26.11 is the first stable version to replace `nixpkgs-<version>-darwin`
channels with `nixpkgs-<version>`.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 9d3430676c77181a2adf3a87218509af8a36f5af)
---
 doc/release-notes/rl-2611.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index efb1ef0f9ad5..172459283779 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -19,6 +19,11 @@
   (Note: It is recommended to use these channel tarballs instead of `github:NixOS/nixpkgs` inputs in cases where
   specific revisions do not need to be pinned. Benefits include smaller download sizes and IPv6 support.)
 
+- The `nixpkgs-<version>-darwin` channels have been removed in favor of
+  `nixpkgs-<version>`. If you were using `nixpkgs-26.05-darwin` (or older),
+  switch to `nixpkgs-26.11` to upgrade. You can see all supported channels at
+  <https://status.nixos.org/>.
+
 - GCC has been updated from GCC 15 to GCC 16. This introduces some backwards-incompatible changes. Refer to the [upstream porting guide](https://gcc.gnu.org/gcc-16/porting_to.html) for details.
 
 - Emacs has been updated to 31.
