From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] createrepo_c: 1.2.5 -> 1.2.6
Date: Tue, 27 Oct 2026 17:56:22 +0000
Message-ID: <579736.patch.9587460cbd6d@nixpkgs.nixlore.dev>
In-Reply-To: <579736@nixpkgs.nixlore.dev>
References: <579736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579736/commits/9587460cbd6d4983f832693211a6bf0657342b34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/createrepo_c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/createrepo_c/package.nix b/pkgs/by-name/cr/createrepo_c/package.nix
index 3b59ff138f31..fab6864eb0f4 100644
--- a/pkgs/by-name/cr/createrepo_c/package.nix
+++ b/pkgs/by-name/cr/createrepo_c/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "createrepo_c";
-  version = "1.2.5";
+  version = "1.2.6";
 
   src = fetchFromGitHub {
     owner = "rpm-software-management";
     repo = "createrepo_c";
     tag = finalAttrs.version;
-    hash = "sha256-SWEwVqFFiHs8AvNZtsiltF643ZFgr5YEPTSw8eAVrLs=";
+    hash = "sha256-6t5g64k2TDWTcbRasZx3NxDXmjqsOAwVMJ9gv7fDFBQ=";
   };
 
   postPatch = ''
