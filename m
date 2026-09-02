From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] lib.licenses: add blessing
Date: Wed, 02 Sep 2026 23:15:55 +0000
Message-ID: <559318.patch.7e393ee6ad69@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/7e393ee6ad6973a640cac79e67ccf18cd4a973ba
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 42eda4e3138b..3a02b94830a1 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -203,6 +203,11 @@ lib.mapAttrs mkLicense (
       fullName = " BitTorrent Open Source License v1.1";
     };
 
+    blessing = {
+      spdxId = "blessing";
+      fullName = "SQLite Blessing";
+    };
+
     boehmGC = {
       spdxId = "Boehm-GC";
       fullName = "Boehm-Demers-Weiser GC License";
