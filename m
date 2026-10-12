From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/61] nixos/doc: Add link for 26.05 stage 1 release notes
Date: Mon, 12 Oct 2026 01:06:06 +0000
Message-ID: <573038.patch.63dcb4d4cd93@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/63dcb4d4cd93df39bcdec14f02cc577429ee8adb
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json                   | 3 +++
 nixos/doc/manual/release-notes/rl-2605.section.md | 4 +++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index bc8550d9a187..0f36c72f22c8 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -331,6 +331,9 @@
   "ssec-testing-user-units": [
     "index.html#ssec-testing-user-units"
   ],
+  "stage-1-26.05": [
+    "release-notes.html#stage-1-26.05"
+  ],
   "test-opt-containerDefaults": [
     "index.html#test-opt-containerDefaults"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index fdaf8179681f..736e685983da 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -4,7 +4,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Stage 1 (a.k.a. initrd) is now based on systemd by default, and the old scripted implementation is deprecated and scheduled for removal in 26.11. If you run into issues migrating, you can [get help from the community](https://nixos.org/community/) or report an issue on GitHub.
+- []{#stage-1-26.05}
+
+  Stage 1 (a.k.a. initrd) is now based on systemd by default, and the old scripted implementation is deprecated and scheduled for removal in 26.11. If you run into issues migrating, you can [get help from the community](https://nixos.org/community/) or report an issue on GitHub.
 
   You can temporarily revert to the scripted stage 1 implementation by disabling `boot.initrd.systemd.enable`, but this is discouraged.
 
