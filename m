From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: change email and add pgp key for dvn0
Date: Mon, 17 Aug 2026 07:05:43 +0000
Message-ID: <553549.patch.deef3519bb9f@nixpkgs.nixlore.dev>
In-Reply-To: <553549@nixpkgs.nixlore.dev>
References: <553549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553549/commits/deef3519bb9f8b3297c4c8457cfda5f439b54024
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 85fe14190fed..c04f2006c279 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7782,7 +7782,8 @@
     matrix = "@dvdznf:gitter.im";
   };
   dvn0 = {
-    email = "git@dvn.me";
+    email = "devan@informatics.coop";
+    keys = [ { fingerprint = "E0F4 87C6 6298 7353 A7D0 E997 8203 BD5C 41D8 29DF"; } ];
     github = "dvn0";
     githubId = 10859387;
     name = "Devan Carpenter";
