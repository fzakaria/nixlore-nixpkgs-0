From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/style.css: fix .nav-sidebar class selector
Date: Sat, 18 Jul 2026 09:40:24 +0000
Message-ID: <543173.patch.e6eb0f883003@nixpkgs.nixlore.dev>
In-Reply-To: <543173@nixpkgs.nixlore.dev>
References: <543173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543173/commits/e6eb0f8830033856a2f258bc72e4979791d24e06
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/doc/style.css b/doc/style.css
index c844d85e9fb7..112491a4b78c 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -525,37 +525,36 @@ nav.toc-sidebar summary {
   list-style: none;
 }
 
-nav.toc summary::before {
+nav.toc-sidebar summary::before {
   content: "▸";
   flex: none;
   font-size: 0.75em;
 }
-nav.toc details[open] > summary::before {
+nav.toc-sidebar details[open] > summary::before {
   content: "▾";
 }
 
-nav.toc a {
+nav.toc-sidebar a {
   display: block;
   width: 100%;
   padding: 3px 8px;
   border-left: 3px solid transparent;
   border-radius: 3px;
   color: inherit;
-  text-decoration: none;
   transition:
     background-color 120ms ease,
     border-color 120ms ease;
 }
-nav.toc a:hover {
+nav.toc-sidebar a:hover {
   background-color: #f2f2f2;
 }
 
-nav.toc a.active {
+nav.toc-sidebar a.active {
   background-color: #d8d8d8;
   border-left-color: #444;
   font-weight: 600;
 }
-nav.toc a.active-trail {
+nav.toc-sidebar a.active-trail {
   border-left-color: #bbb;
   background-color: #e8e8e8;
 }
