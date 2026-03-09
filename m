From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] errands: fix dependencies for version 46.2.10
Date: Mon, 09 Mar 2026 07:56:57 +0000
Message-ID: <498159.patch.d83d38c7d6e5@nixpkgs.nixlore.dev>
In-Reply-To: <498159@nixpkgs.nixlore.dev>
References: <498159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498159/commits/d83d38c7d6e59a2f22440aa500712eadccb357f7
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/errands/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/er/errands/package.nix b/pkgs/by-name/er/errands/package.nix
index 2f7c2161415a..c6c68ff8c83a 100644
--- a/pkgs/by-name/er/errands/package.nix
+++ b/pkgs/by-name/er/errands/package.nix
@@ -52,6 +52,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     lxml
     caldav
     pycryptodomex
+    urllib3
+    requests
   ];
 
   dontWrapGApps = true;
