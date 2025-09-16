From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add gpg key for jasonxue1
Date: Tue, 16 Sep 2025 11:54:34 +0000
Message-ID: <443403.patch.2b5004ce5222@nixpkgs.nixlore.dev>
In-Reply-To: <443403@nixpkgs.nixlore.dev>
References: <443403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443403/commits/2b5004ce52225000d109ba1cfb97d6c1bd0cae4f
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8c380244ba77..15fd6cf664b8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11612,6 +11612,11 @@
     github = "jasonxue1";
     githubId = 103628493;
     name = "jasonxue";
+    keys = [
+      {
+        fingerprint = "067A 9B58 DAC4 1C31 D688  81A9 EC23 DBDD B617 6861";
+      }
+    ];
   };
   jaspersurmont = {
     email = "jasper@surmont.dev";
