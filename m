From: "Yuki Sireneva" <sylfn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc/rl-2611: mention `pqos-wrapper` removal
Date: Wed, 13 May 2026 20:26:14 +0000
Message-ID: <519902.patch.fd154a9e0e3c@nixpkgs.nixlore.dev>
In-Reply-To: <519902@nixpkgs.nixlore.dev>
References: <519902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519902/commits/fd154a9e0e3c352a6352385800696205e011f286
X-GitHub-Login: purplesyringa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 6f2246688d21..a13644acfd6f 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -10,7 +10,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `pqos-wrapper` was removed
+  as it has been unmaintained since 2022
+  and not widely used.
 
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
