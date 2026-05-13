From: "Yuki Sireneva" <sylfn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/doc/rl-2611: mention `programs.pqos-wrapper` removal
Date: Wed, 13 May 2026 20:26:16 +0000
Message-ID: <519902.patch.dfd7b7c871e3@nixpkgs.nixlore.dev>
In-Reply-To: <519902@nixpkgs.nixlore.dev>
References: <519902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519902/commits/dfd7b7c871e3ec0fb48e3564362b91a275cbceb2
X-GitHub-Login: purplesyringa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c017279d73b5..3d53f1f20930 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -16,7 +16,12 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `programs.pqos-wrapper` module has been deleted
+  as the corresponding package has been dropped from nixpkgs.
+
+- `programs.benchexec.enable = true`
+  no longer sets `programs.pqos-wrapper.enable = true`
+  as the corresponding module has been deleted.
 
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
