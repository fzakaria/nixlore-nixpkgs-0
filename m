From: "yjymosheng" <yjymosheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add yjymosheng
Date: Sat, 11 Apr 2026 19:40:09 +0000
Message-ID: <509065.patch.56ee84a08d27@nixpkgs.nixlore.dev>
In-Reply-To: <509065@nixpkgs.nixlore.dev>
References: <509065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509065/commits/56ee84a08d27d2b6ad51e060e5dd598585e30092
X-GitHub-Login: yjymosheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25956a9a243b..dcdfa1da06cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10588,6 +10588,12 @@ with pkgs;
   });
   trae-cn-fhsWithPackages = trae-cn.fhsWithPackages;
 
+  trae-cn-fhs = trae-cn.fhs.overrideAttrs (_: {
+    strictDeps = true;
+    __structuredAttrs = true;
+  });
+  trae-cn-fhsWithPackages = trae-cn.fhsWithPackages;
+
   whispers = with python3Packages; toPythonApplication whispers;
 
   # Should always be the version with the most features
