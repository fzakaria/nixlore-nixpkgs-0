From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/style.css: clamp content max-width
Date: Sun, 12 Jul 2026 19:06:18 +0000
Message-ID: <541153.patch.69640f6d1f78@nixpkgs.nixlore.dev>
In-Reply-To: <541153@nixpkgs.nixlore.dev>
References: <541153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541153/commits/69640f6d1f788e631b7457681ec278010dfd9a74
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/style.css b/doc/style.css
index 8b426e72de24..8f891a2f44b0 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -23,14 +23,14 @@ body {
 @media screen and (min-width: 992px) {
   .book,
   .appendix {
-    max-width: 60rem;
+    max-width: 55rem;
   }
 }
 
 @media screen and (min-width: 1200px) {
   .book,
   .appendix {
-    max-width: 73rem;
+    max-width: 55rem;
   }
 }
 
