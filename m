From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kguiaddons: fix kdeconnect clipboard crash
Date: Sat, 17 Jan 2026 13:51:22 +0000
Message-ID: <481035.patch.faba2c2510c3@nixpkgs.nixlore.dev>
In-Reply-To: <481035@nixpkgs.nixlore.dev>
References: <481035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481035/commits/faba2c2510c33b27bc5ba2baab50e310ca0fa543
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/frameworks.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index 9662006aaaf3..1b11d8a02ba0 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -145,9 +145,9 @@
     "hash": "sha256-My4749CsKuyOeGQZweh1obM66EuKraMoNjnezMb/1Ng="
   },
   "kguiaddons": {
-    "version": "6.22.0",
-    "url": "mirror://kde/stable/frameworks/6.22/kguiaddons-6.22.0.tar.xz",
-    "hash": "sha256-t2Urzr6/yMH9ook8Gu/0E2xYbud//G5YnjY08OVTnu8="
+    "version": "6.22.1",
+    "url": "mirror://kde/stable/frameworks/6.22/kguiaddons-6.22.1.tar.xz",
+    "hash": "sha256-o/WWMtdY753x2uPqQ8it9GFT+aN+Awk48TX6n5gW1bk="
   },
   "kholidays": {
     "version": "6.22.0",
