From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove optional fields from giomf
Date: Tue, 22 Sep 2026 10:07:01 +0000
Message-ID: <565800.patch.40e06781fbc3@nixpkgs.nixlore.dev>
In-Reply-To: <565800@nixpkgs.nixlore.dev>
References: <565800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565800/commits/40e06781fbc3fbc54af9117a7b611556adf1ed82
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ff10f07d5cd..2b4f9bd90575 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10491,10 +10491,9 @@
     name = "Luis G. Torres";
   };
   giomf = {
-    email = "giomf@mailbox.org";
+    name = "giomf";
     github = "giomf";
     githubId = 35076723;
-    name = "Guillaume Fournier";
   };
   giorgiga = {
     email = "giorgio.gallo@bitnic.it";
