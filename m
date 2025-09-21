From: "Alice Jacka" <jacka.alice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add non-bin
Date: Sun, 21 Sep 2025 11:00:38 +0000
Message-ID: <444936.patch.91d6b30a22fd@nixpkgs.nixlore.dev>
In-Reply-To: <444936@nixpkgs.nixlore.dev>
References: <444936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444936/commits/91d6b30a22fd7ab0c618df2bf599a36b7dda8214
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8483c23a6a1d..ba68dc8ae8cb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18650,6 +18650,11 @@
     githubId = 47303199;
     name = "Simon Gutgesell";
   };
+  non-bin = {
+    name = "Alice Jacka";
+    github = "non-bin";
+    githubId = 36313060;
+  };
   noodlez1232 = {
     email = "contact@nathanielbarragan.xyz";
     matrix = "@noodlez1232:matrix.org";
