From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/style.css: remove dead inline-code styling
Date: Fri, 10 Jul 2026 13:31:18 +0000
Message-ID: <540346.patch.819b2b05221f@nixpkgs.nixlore.dev>
In-Reply-To: <540346@nixpkgs.nixlore.dev>
References: <540346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540346/commits/819b2b05221f1c1b298fbb7839bf52364d9acdcc
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/doc/style.css b/doc/style.css
index 3cb0330b0b3b..bcc7e7f13507 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -263,16 +263,6 @@ code {
   font-family: monospace;
 }
 
-code {
-  color: #ff8657;
-  background: #f4f4f4;
-  display: inline-block;
-  padding: 0 0.5rem;
-  border: 1px solid #d8d8d8;
-  border-radius: 0.5rem;
-  line-height: 1.57777778;
-}
-
 div.book .programlisting,
 div.appendix .programlisting {
   border-radius: 0.5rem;
@@ -378,11 +368,6 @@ div.appendix dt {
 
 div.book code,
 div.appendix code {
-  padding: 0;
-  border: 0;
-  background-color: inherit;
-  color: inherit;
-  font-size: 100%;
   -webkit-hyphens: none;
   -moz-hyphens: none;
   hyphens: none;
