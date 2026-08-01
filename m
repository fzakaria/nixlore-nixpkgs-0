From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: update yarn
Date: Sat, 01 Aug 2026 13:22:09 +0000
Message-ID: <548091.patch.a472846c1f74@nixpkgs.nixlore.dev>
In-Reply-To: <548091@nixpkgs.nixlore.dev>
References: <548091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548091/commits/a472846c1f749120abdc04b5dcac5c14c6510c19
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5c0b9217a4a52e70e2b200703e60bbe2ac776a4)
---
 maintainers/maintainer-list.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6719f814fbd5..e46561539d29 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30314,9 +30314,13 @@
   };
   yarn = {
     name = "yarncat";
+    email = "nix@yarncat.moe";
     github = "yaaaarn";
     githubId = 30006414;
-    email = "nix@yarncat.moe";
+    matrix = "@y:mx.yarncat.moe";
+    keys = [
+      { fingerprint = "6611 1CEA 8D78 A13E C6D6 FD13 7900 447A E348 FF4D"; }
+    ];
   };
   yarny = {
     github = "Yarny0";
