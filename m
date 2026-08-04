From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] kolla: add missing ddt test dependency
Date: Tue, 04 Aug 2026 21:32:12 +0000
Message-ID: <549305.patch.d52ccf22791b@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/d52ccf22791bf109ae3c209ceaff7d5abc2f9a97
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kolla/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
index 1d092b225ffa..4e491bae313e 100644
--- a/pkgs/by-name/ko/kolla/package.nix
+++ b/pkgs/by-name/ko/kolla/package.nix
@@ -55,6 +55,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     oslotest
     hacking
     bashate
+    ddt
   ];
 
   meta = {
