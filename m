From: =?utf-8?q?Christopher_Fred=C3=A9n?= <me@icetan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add icetan
Date: Thu, 31 Jul 2025 21:08:36 +0000
Message-ID: <429955.patch.ede4dd36924b@nixpkgs.nixlore.dev>
In-Reply-To: <429955@nixpkgs.nixlore.dev>
References: <429955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429955/commits/ede4dd36924bf398598c5a510539fcddbab3b278
X-GitHub-Login: icetan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 230358d5b068..cfbcd5d5428e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10597,6 +10597,18 @@
     githubId = 51162078;
     name = "IceDBorn";
   };
+  icetan = {
+    name = "Christopher Fredén";
+    email = "me@icetan.org";
+    matrix = "@icetan:matrix.org";
+    github = "icetan";
+    githubId = 839982;
+    keys = [
+      {
+        fingerprint = "D572 2356 FAE3 D9C5 3753  C464 E4A6 9EDB E76F 692E";
+      }
+    ];
+  };
   icewind1991 = {
     name = "Robin Appelman";
     email = "robin@icewind.nl";
