From: "orzklv" <sakhib@orzklv.uz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add shakhzodkudratov and to uzinfocom team
Date: Fri, 15 Aug 2025 05:06:26 +0000
Message-ID: <433895.patch.8f5612dd64bb@nixpkgs.nixlore.dev>
In-Reply-To: <433895@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895/commits/8f5612dd64bb04eab2080479a291096bc2b433ff
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0f7d83033528..ceb588a6098b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23121,6 +23121,12 @@
     githubId = 1588288;
     name = "Shahrukh Khan";
   };
+  shakhzodkudratov = {
+    email = "shakhzodkudratov@gmail.com";
+    github = "shakhzodkudratov";
+    githubId = 37299109;
+    name = "Shakhzod Kudratov";
+  };
   shamilton = {
     email = "sgn.hamilton@protonmail.com";
     github = "SCOTT-HAMILTON";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6cbbf8f719e1..62884bd1b246 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1257,6 +1257,7 @@ with lib.maintainers;
       orzklv
       bahrom04
       bemeritus
+      shakhzodkudratov
     ];
     scope = "Maintain Uzbek Linux state & community packages and modules.";
     shortName = "Uzinfocom Open Source";
