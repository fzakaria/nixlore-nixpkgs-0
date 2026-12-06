From: "indium114" <indium114@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add indium114's new gpg key
Date: Sun, 06 Dec 2026 16:02:43 +0000
Message-ID: <598354.patch.34945ec201c9@nixpkgs.nixlore.dev>
In-Reply-To: <598354@nixpkgs.nixlore.dev>
References: <598354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598354/commits/34945ec201c92507089164a6ce61b3b3f3bdbb6c
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0808d34deb40..22e4204de6c2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12670,7 +12670,10 @@
     github = "indium114";
     githubId = 156162907;
     matrix = "@indium114:matrix.org";
-    keys = [ { fingerprint = "FEC7 A1E4 0F1A 528B 865C  A0B8 6249 5C16 5883 2CF0"; } ];
+    keys = [
+      { fingerprint = "FEC7 A1E4 0F1A 528B 865C  A0B8 6249 5C16 5883 2CF0"; }
+      { fingerprint = "209D 6D9C 7B87 E653 4D7C  87EF A6BD E3D7 A050 8C34"; }
+    ];
   };
   ineol = {
     email = "leo.stefanesco@gmail.com";
